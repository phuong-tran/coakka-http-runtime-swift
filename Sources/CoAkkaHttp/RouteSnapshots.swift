import CCoAkkaManagedHost

public struct RouteIdentity: Sendable {
    public let routeCount: UInt32
    public let routeGeneration: UInt64
    public let metadataGeneration: UInt64
    public let bindingChangeSequence: UInt64

    init(_ value: coakka_http_host_route_identity_t) {
        routeCount = value.route_count
        routeGeneration = value.route_generation
        metadataGeneration = value.metadata_generation
        bindingChangeSequence = value.binding_change_sequence
    }
}

public struct RouteState: Sendable {
    public let routeID: UInt64
    public let handlerBindingID: UInt64
    public let bindingRevision: UInt64

    init(_ value: coakka_http_host_route_state_t) {
        routeID = value.route_id
        handlerBindingID = value.handler_binding_id
        bindingRevision = value.binding_revision
    }
}

public struct PublicationOutcome: Sendable {
    public let code: UInt32
    public let activationID: UInt64
    public let operationDigest: UInt64
    public let previousRouteGeneration: UInt64
    public let previousMetadataGeneration: UInt64
    public let previousBindingChangeSequence: UInt64
    public let effectiveRouteGeneration: UInt64
    public let effectiveMetadataGeneration: UInt64
    public let effectiveBindingChangeSequence: UInt64
    public let actual: UInt64
    public let limit: UInt64
    public let routeCount: UInt32
    public let rejectedRouteIndex: UInt32
    public let changed: Bool
    public let replayed: Bool
    public let requestRetirement: RequestRetirement

    init(_ value: coakka_http_host_publication_outcome_t) {
        code = value.code
        activationID = value.activation_id
        operationDigest = value.operation_digest
        previousRouteGeneration = value.previous_route_generation
        previousMetadataGeneration = value.previous_metadata_generation
        previousBindingChangeSequence = value.previous_binding_change_sequence
        effectiveRouteGeneration = value.effective_route_generation
        effectiveMetadataGeneration = value.effective_metadata_generation
        effectiveBindingChangeSequence = value.effective_binding_change_sequence
        actual = value.actual
        limit = value.limit
        routeCount = value.route_count
        rejectedRouteIndex = value.rejected_route_index
        changed = value.changed != 0
        replayed = value.replayed != 0
        requestRetirement = RequestRetirement(value.request_retirement)
    }
}
