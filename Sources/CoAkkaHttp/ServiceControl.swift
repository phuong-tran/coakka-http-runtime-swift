import CCoAkkaManagedHost

public enum ReaderError: Error {
    case readerAlreadyActive
}

extension NativeArguments {
    func options(_ options: ServiceOptions?, monitor: MonitorOptions?, routes: [HttpRoute]) throws
        -> coakka_managed_options {
        var result = coakka_managed_options()
        result.metadata = try metadata(routes)
        if let monitor {
            result.event_capacity = monitor.eventCapacity
            result.max_events_per_read = monitor.maxEventsPerRead
            result.signal_reserved = monitor.reserveSignal ? 1 : 0
            result.fixed_latency_buckets = monitor.fixedLatencyBuckets ? 1 : 0
        }
        guard let options else { return result }
        result.max_total_static_assets = options.maxTotalStaticAssets
        result.use_io_uring = options.useIoUring ? 1 : 0
        result.reserve_websocket = options.reserveWebSocket ? 1 : 0
        result.omit_buffered_success_events = options.omitBufferedSuccessEvents ? 1 : 0
        if let gzip = options.compression {
            var input = coakka_http_host_compression_t()
            input.struct_size = UInt32(MemoryLayout.size(ofValue: input))
            input.enabled = 1
            input.minimum_body_bytes = gzip.minimumBodyBytes
            input.maximum_body_bytes = gzip.maximumBodyBytes
            input.maximum_encoded_bytes = gzip.maximumEncodedBytes
            input.workspace_bytes = gzip.workspaceBytes
            input.gzip_level = gzip.gzipLevel
            result.compression = try keep(input)
        }
        if let inspection = options.inspection {
            var input = coakka_http_host_inspection_options_t()
            input.struct_size = UInt32(MemoryLayout.size(ofValue: input))
            input.allow_plaintext_loopback = inspection.allowPlaintextLoopback ? 1 : 0
            input.runtime_instance_id = inspection.runtimeInstanceID
            input.runtime_generation = inspection.runtimeGeneration
            input.bearer_file = try add(inspection.bearerFile)
            result.inspection = try keep(input)
        }
        return result
    }
}

extension HttpService {
    /// Explicit process probe. Reading capabilities does not require starting a service.
    public static func inspectRuntime() throws -> RuntimeInfo {
        var result = coakka_http_host_runtime_info_t()
        try check(coakka_managed_runtime_inspect(&result))
        return RuntimeInfo(result)
    }

    /// A valid unsupported declaration still carries the missing capabilities.
    public static func planService(required: HttpCapabilities, adapter: HttpCapabilities)
        -> (status: CoreStatus, plan: ServicePlan?) {
        guard coreABI == 10 else { return (.unsupported, nil) }
        var result = coakka_http_host_service_plan_t()
        let status = CoreStatus(rawValue: coakka_managed_plan_service(required.rawValue, adapter.rawValue, &result))
        return (status, status == .ok || status == .unsupported ? ServicePlan(result) : nil)
    }

    public func readLimits() throws -> HttpLimits {
        try lock.withLock {
            var result = coakka_managed_limits()
            try Self.check(coakka_managed_read_limits(try handle(), &result))
            return HttpLimits(result)
        }
    }

    public func readServiceInfo() throws -> ServiceInfo {
        try lock.withLock {
            var result = coakka_http_host_service_info_t()
            try Self.check(coakka_managed_service_info(try handle(), &result))
            return ServiceInfo(result)
        }
    }

    public func readHealth() throws -> ServiceHealth {
        try lock.withLock {
            var result = coakka_http_host_health_t()
            try Self.check(coakka_managed_service_health(try handle(), &result))
            return ServiceHealth(result)
        }
    }

    public func probeLiveness(timeoutMilliseconds: UInt64) throws -> ServiceHealth {
        try lock.withLock {
            var result = coakka_http_host_health_t()
            try Self.check(coakka_managed_probe_liveness(try handle(), timeoutMilliseconds, &result))
            return ServiceHealth(result)
        }
    }

    public func fail(_ exchange: Exchange, reason: UInt32, detail: String? = nil) throws -> CoreStatus {
        guard exchange.owner === exchangeOwner else { return .staleExchange }
        let storage = NativeArguments()
        let bytes = try storage.add(detail)
        return try withExtendedLifetime(storage) {
            try lock.withLock {
                CoreStatus(rawValue: coakka_managed_fail(try handle(), exchange.native, reason, bytes))
            }
        }
    }

    /// Run synchronously on one OS thread. Stop and close child services before returning.
    /// A failure to restore placement is always reported to the caller.
    public static func withCPUPlacement<T>(_ policy: CPUPolicy, perform: (CPUInfo) throws -> T) throws -> T {
        var scope: OpaquePointer?
        var issue = coakka_http_host_issue_t()
        let entry = coakka_managed_cpu_enter(policy.rawValue, &scope, &issue)
        try checkStartup(entry, issue: issue)
        let work = Result<T, Error> {
            var info = coakka_http_host_cpu_info_t()
            try check(coakka_managed_cpu_info(scope, &info))
            guard info.selected_cpu_count <= 2 else { throw CoreStatus.capacityExhausted }
            return try perform(CPUInfo(info))
        }
        let exit = coakka_managed_cpu_leave(&scope, &issue)
        try checkStartup(exit, issue: issue)
        return try work.get()
    }
}
