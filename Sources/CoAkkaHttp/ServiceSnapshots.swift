import CCoAkkaManagedHost

public struct RuntimeInfo: Sendable {
    public let abiVersion: UInt32
    public let features: HttpCapabilities
    public let ioUringCompiled: Bool
    public let ioUringProbed: Bool
    public let ioUringSupported: Bool
    public let ioUringProbeError: Int32

    init(_ value: coakka_http_host_runtime_info_t) {
        abiVersion = value.abi_version
        features = HttpCapabilities(rawValue: value.features)
        ioUringCompiled = value.io_uring_compiled != 0
        ioUringProbed = value.io_uring_probed != 0
        ioUringSupported = value.io_uring_supported != 0
        ioUringProbeError = value.io_uring_probe_error
    }
}

public struct ServicePlan: Sendable {
    public let supported: Bool
    public let requiredCapabilities: HttpCapabilities
    public let adapterCapabilities: HttpCapabilities
    public let missingCapabilities: HttpCapabilities

    init(_ value: coakka_http_host_service_plan_t) {
        supported = value.supported != 0
        requiredCapabilities = HttpCapabilities(rawValue: value.required_capabilities)
        adapterCapabilities = HttpCapabilities(rawValue: value.adapter_capabilities)
        missingCapabilities = HttpCapabilities(rawValue: value.missing_capabilities)
    }
}

public struct ServiceInfo: Sendable {
    public let abiVersion: UInt32
    public let ioUringRequested: Bool
    public let ioUringEffective: Bool
    public let ioUringCompiled: Bool
    public let ioUringProbed: Bool
    public let ioUringSupported: Bool
    public let serviceStarted: Bool
    public let ioFallbackReason: UInt32
    public let ioUringProbeError: Int32
    public let requestNotificationBatchSize: UInt32
    public let eventLoopCPUMaskSupported: Bool
    public let eventLoopCPUMaskApplied: Bool
    public let eventLoopCPUMask: UInt64
    public let terminalNotificationBatchSize: UInt32
    public let execution: ExecutionInfo
    public let selection: ExecutionSelection

    init(_ value: coakka_http_host_service_info_t) {
        abiVersion = value.abi_version
        ioUringRequested = value.io_uring_requested != 0
        ioUringEffective = value.io_uring_effective != 0
        ioUringCompiled = value.io_uring_compiled != 0
        ioUringProbed = value.io_uring_probed != 0
        ioUringSupported = value.io_uring_supported != 0
        serviceStarted = value.service_started != 0
        ioFallbackReason = value.io_fallback_reason
        ioUringProbeError = value.io_uring_probe_error
        requestNotificationBatchSize = value.request_notification_batch_size
        eventLoopCPUMaskSupported = value.event_loop_cpu_mask_supported != 0
        eventLoopCPUMaskApplied = value.event_loop_cpu_mask_applied != 0
        eventLoopCPUMask = value.event_loop_cpu_mask
        terminalNotificationBatchSize = value.terminal_notification_batch_size
        execution = ExecutionInfo(value.execution)
        selection = ExecutionSelection(value.selection)
    }
}

public struct ExecutionInfo: Sendable {
    public let configuredEventLoops: UInt32
    public let activeEventLoops: UInt32
    public let drainingEventLoops: UInt32
    public let failedEventLoops: UInt32
    public let observed: Bool

    init(_ value: coakka_http_execution_info_t) {
        configuredEventLoops = value.configured_event_loops
        activeEventLoops = value.active_event_loops
        drainingEventLoops = value.draining_event_loops
        failedEventLoops = value.failed_event_loops
        observed = value.observed != 0
    }
}

public struct ExecutionSelection: Sendable {
    public let requestedMode: UInt32
    public let requestedCount: UInt32
    public let selectedCount: UInt32
    public let reason: UInt32

    init(_ value: coakka_http_execution_selection_t) {
        requestedMode = value.requested_mode
        requestedCount = value.requested_count
        selectedCount = value.selected_count
        reason = value.reason
    }
}

public struct ServiceActivity: Sendable {
    public let activeRequests: UInt32
    public let pendingRequests: UInt32
    public let activeConnections: UInt32
    public let websocketSessions: UInt32
    public let outboundPending: UInt32

    init(_ value: coakka_http_host_activity_t) {
        activeRequests = value.active_requests
        pendingRequests = value.pending_requests
        activeConnections = value.active_connections
        websocketSessions = value.websocket_sessions
        outboundPending = value.outbound_pending
    }
}

public struct ServiceHealth: Sendable {
    public let lifecycle: UInt32
    public let snapshotSequence: UInt64
    public let observedMonotonicNanoseconds: UInt64
    public let progressSequence: UInt64
    public let progressMonotonicNanoseconds: UInt64
    public let acknowledgedProbeSequence: UInt64
    public let acknowledgedProbeMonotonicNanoseconds: UInt64
    public let routeGeneration: UInt64
    public let metadataGeneration: UInt64
    public let bindingChangeSequence: UInt64
    public let ready: Bool
    public let admissionOpen: Bool
    public let activity: ServiceActivity

    init(_ value: coakka_http_host_health_t) {
        lifecycle = value.lifecycle
        snapshotSequence = value.snapshot_sequence
        observedMonotonicNanoseconds = value.observed_monotonic_ns
        progressSequence = value.progress_sequence
        progressMonotonicNanoseconds = value.progress_monotonic_ns
        acknowledgedProbeSequence = value.acknowledged_probe_sequence
        acknowledgedProbeMonotonicNanoseconds = value.acknowledged_probe_monotonic_ns
        routeGeneration = value.route_generation
        metadataGeneration = value.metadata_generation
        bindingChangeSequence = value.binding_change_sequence
        ready = value.ready != 0
        admissionOpen = value.admission_open != 0
        activity = ServiceActivity(value.activity)
    }
}

public struct CPUInfo: Sendable {
    public let requestedPolicy: UInt32
    public let placement: UInt32
    public let availableCPUCount: UInt32
    public let selectedCPUIDs: [UInt32]

    init(_ value: coakka_http_host_cpu_info_t) {
        requestedPolicy = value.requested_policy
        placement = value.placement
        availableCPUCount = value.available_cpu_count
        selectedCPUIDs = Array([value.selected_cpu_ids.0, value.selected_cpu_ids.1].prefix(Int(value.selected_cpu_count)))
    }
}
