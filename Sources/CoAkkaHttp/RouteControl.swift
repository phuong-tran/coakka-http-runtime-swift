import CCoAkkaManagedHost

extension NativeArguments {
    func projectRoutes(_ routes: [HttpRoute]) throws -> [coakka_managed_route] {
        guard routes.count <= 1024 else { throw CoreStatus.capacityExhausted }
        return try routes.map { route in
            var item = coakka_managed_route()
            item.route_id = route.routeID
            item.binding_id = route.bindingID
            item.method = try add(route.method)
            item.pattern = try add(route.pattern)
            item.stream_request = route.bodyMode == .streaming ? 1 : 0
            item.websocket = route.webSocket ? 1 : 0
            if let body = route.bodyPolicy {
                item.body_policy = 1
                item.max_body_bytes = body.maxBodyBytes
                item.accept_absent = body.acceptAbsent ? 1 : 0
                item.accept_other = body.acceptOther ? 1 : 0
                item.accept_form = body.acceptFormURLEncoded ? 1 : 0
                item.accept_multipart = body.acceptMultipartFormData ? 1 : 0
            }
            return item
        }
    }

    func metadata(_ routes: [HttpRoute]) throws
        -> UnsafePointer<UnsafePointer<coakka_http_host_route_api_metadata_t>?>? {
        guard routes.contains(where: { $0.metadata != nil }) else { return nil }
        return try map(routes) { route in
            try route.metadata.map { try keep($0.native(self)) }
        }
    }
}

extension RequestRetirement {
    init(_ value: coakka_http_request_retirement_t) {
        self.init(state: value.state, code: value.code,
                  quiescentSources: value.quiescent_sources, sources: value.sources)
    }
}

public struct RouteSnapshot: Sendable {
    public let identity: RouteIdentity
    public let routes: [RouteState]
}

extension HttpService {
    public func readRoutes() throws -> RouteSnapshot {
        try lock.withLock {
            var identity = coakka_http_host_route_identity_t()
            var routes = [coakka_http_host_route_state_t](repeating: .init(), count: 1024)
            let capacity = UInt32(routes.count)
            try Self.check(coakka_managed_route_snapshot(try handle(), &routes, capacity, &identity))
            guard identity.route_count <= capacity else { throw CoreStatus.capacityExhausted }
            return RouteSnapshot(identity: RouteIdentity(identity),
                                 routes: routes.prefix(Int(identity.route_count)).map(RouteState.init))
        }
    }

    /// Core reports both the new route identity and retirement of old request captures.
    /// Application-owned callback and session lifetimes remain separate.
    public func publishRoutes(activationID: UInt64, expected: RouteIdentity,
                              routes: [HttpRoute]) throws -> PublicationOutcome {
        let storage = NativeArguments()
        let definitions = try storage.projectRoutes(routes)
        let metadata = try storage.metadata(routes)
        return try withExtendedLifetime(storage) {
            try lock.withLock {
                var result = coakka_http_host_publication_outcome_t()
                try Self.check(coakka_managed_publish_routes(
                    try handle(), activationID, expected.routeGeneration, expected.metadataGeneration,
                    expected.bindingChangeSequence, definitions, UInt32(definitions.count), metadata, &result))
                return PublicationOutcome(result)
            }
        }
    }
}
