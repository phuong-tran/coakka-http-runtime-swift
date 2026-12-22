import CCoAkkaManagedHost

/// Zero forwards the ABI default request. Read back accepted values with readLimits().
public struct HttpLimits: Sendable, Equatable {
    public var maxRoutes: UInt32 = 0
    public var maxTotalSegments: UInt32 = 0
    public var maxRouteBytes: UInt32 = 0
    public var maxTotalRouteMetadataBytes: UInt64 = 0
    public var maxCapturesPerRoute: UInt32 = 0
    public var activationHistoryCapacity: UInt32 = 0
    public var routeControlCapacity: UInt32 = 0
    public var routeControlHistoryCapacity: UInt32 = 0
    public var routeControlMaxCommandsPerTurn: UInt32 = 0
    public var deadlineTickMilliseconds: UInt32 = 0
    public var connectionTimeoutBatchSize: UInt32 = 0
    public var requestNotificationProfile: UInt32 = 0
    public var terminalNotificationProfile: UInt32 = 0
    public var eventLoopCPUMask: UInt64 = 0
    public var maxConnections: UInt32 = 0
    public var maxActiveRequests: UInt32 = 0
    public var requestQueueCapacity: UInt32 = 0
    public var completionQueueCapacity: UInt32 = 0
    public var completionBatchSize: UInt32 = 0
    public var terminalQueueCapacity: UInt32 = 0
    public var maxHeaderCount: UInt32 = 0
    public var maxHeaderBytes: UInt32 = 0
    public var requestStreamChunkSlots: UInt32 = 0
    public var requestStreamMaxRetainedItems: UInt32 = 0
    public var responseStreamChunkSlots: UInt32 = 0
    public var responseStreamMaxRetainedItems: UInt32 = 0
    public var maxRequestBodyBytes: UInt64 = 0
    public var maxResponseBodyBytes: UInt64 = 0
    public var keepAliveTimeoutMilliseconds: UInt64 = 0
    public var headerTimeoutMilliseconds: UInt64 = 0
    public var bodyTimeoutMilliseconds: UInt64 = 0
    public var handlerTimeoutMilliseconds: UInt64 = 0
    public var idleTimeoutMilliseconds: UInt64 = 0
    public var drainTimeoutMilliseconds: UInt64 = 0
    public var stopTimeoutMilliseconds: UInt64 = 0
    public var responseWriteTimeoutMilliseconds: UInt64 = 0
    public var requestStreamMaxChunkBytes: UInt64 = 0
    public var requestStreamMaxTrailerBytes: UInt64 = 0
    public var requestStreamMaxRetainedBytes: UInt64 = 0
    public var requestStreamMaxTotalRetainedBytes: UInt64 = 0
    public var responseStreamMaxChunkBytes: UInt64 = 0
    public var responseStreamMaxTrailerBytes: UInt64 = 0
    public var responseStreamMaxRetainedBytes: UInt64 = 0
    public var responseStreamMaxTotalRetainedBytes: UInt64 = 0

    public init() {}

    init(_ value: coakka_managed_limits) {
        maxRoutes = value.max_routes
        maxTotalSegments = value.max_total_segments
        maxRouteBytes = value.max_route_bytes
        maxTotalRouteMetadataBytes = value.max_total_route_metadata_bytes
        maxCapturesPerRoute = value.max_captures_per_route
        activationHistoryCapacity = value.activation_history_capacity
        routeControlCapacity = value.route_control_capacity
        routeControlHistoryCapacity = value.route_control_history_capacity
        routeControlMaxCommandsPerTurn = value.route_control_max_commands_per_turn
        deadlineTickMilliseconds = value.deadline_tick_ms
        connectionTimeoutBatchSize = value.connection_timeout_batch_size
        requestNotificationProfile = value.request_notification_profile
        terminalNotificationProfile = value.terminal_notification_profile
        eventLoopCPUMask = value.event_loop_cpu_mask
        maxConnections = value.max_connections
        maxActiveRequests = value.max_active_requests
        requestQueueCapacity = value.request_queue_capacity
        completionQueueCapacity = value.completion_queue_capacity
        completionBatchSize = value.completion_batch_size
        terminalQueueCapacity = value.terminal_queue_capacity
        maxHeaderCount = value.max_header_count
        maxHeaderBytes = value.max_header_bytes
        requestStreamChunkSlots = value.request_stream_chunk_slots
        requestStreamMaxRetainedItems = value.request_stream_max_retained_items
        responseStreamChunkSlots = value.response_stream_chunk_slots
        responseStreamMaxRetainedItems = value.response_stream_max_retained_items
        maxRequestBodyBytes = value.max_request_body_bytes
        maxResponseBodyBytes = value.max_response_body_bytes
        keepAliveTimeoutMilliseconds = value.keep_alive_timeout_ms
        headerTimeoutMilliseconds = value.header_timeout_ms
        bodyTimeoutMilliseconds = value.body_timeout_ms
        handlerTimeoutMilliseconds = value.handler_timeout_ms
        idleTimeoutMilliseconds = value.idle_timeout_ms
        drainTimeoutMilliseconds = value.drain_timeout_ms
        stopTimeoutMilliseconds = value.stop_timeout_ms
        responseWriteTimeoutMilliseconds = value.response_write_timeout_ms
        requestStreamMaxChunkBytes = value.request_stream_max_chunk_bytes
        requestStreamMaxTrailerBytes = value.request_stream_max_trailer_bytes
        requestStreamMaxRetainedBytes = value.request_stream_max_retained_bytes
        requestStreamMaxTotalRetainedBytes = value.request_stream_max_total_retained_bytes
        responseStreamMaxChunkBytes = value.response_stream_max_chunk_bytes
        responseStreamMaxTrailerBytes = value.response_stream_max_trailer_bytes
        responseStreamMaxRetainedBytes = value.response_stream_max_retained_bytes
        responseStreamMaxTotalRetainedBytes = value.response_stream_max_total_retained_bytes
    }

    var native: coakka_managed_limits {
        var value = coakka_managed_limits()
        value.max_routes = maxRoutes
        value.max_total_segments = maxTotalSegments
        value.max_route_bytes = maxRouteBytes
        value.max_total_route_metadata_bytes = maxTotalRouteMetadataBytes
        value.max_captures_per_route = maxCapturesPerRoute
        value.activation_history_capacity = activationHistoryCapacity
        value.route_control_capacity = routeControlCapacity
        value.route_control_history_capacity = routeControlHistoryCapacity
        value.route_control_max_commands_per_turn = routeControlMaxCommandsPerTurn
        value.deadline_tick_ms = deadlineTickMilliseconds
        value.connection_timeout_batch_size = connectionTimeoutBatchSize
        value.request_notification_profile = requestNotificationProfile
        value.terminal_notification_profile = terminalNotificationProfile
        value.event_loop_cpu_mask = eventLoopCPUMask
        value.max_connections = maxConnections
        value.max_active_requests = maxActiveRequests
        value.request_queue_capacity = requestQueueCapacity
        value.completion_queue_capacity = completionQueueCapacity
        value.completion_batch_size = completionBatchSize
        value.terminal_queue_capacity = terminalQueueCapacity
        value.max_header_count = maxHeaderCount
        value.max_header_bytes = maxHeaderBytes
        value.request_stream_chunk_slots = requestStreamChunkSlots
        value.request_stream_max_retained_items = requestStreamMaxRetainedItems
        value.response_stream_chunk_slots = responseStreamChunkSlots
        value.response_stream_max_retained_items = responseStreamMaxRetainedItems
        value.max_request_body_bytes = maxRequestBodyBytes
        value.max_response_body_bytes = maxResponseBodyBytes
        value.keep_alive_timeout_ms = keepAliveTimeoutMilliseconds
        value.header_timeout_ms = headerTimeoutMilliseconds
        value.body_timeout_ms = bodyTimeoutMilliseconds
        value.handler_timeout_ms = handlerTimeoutMilliseconds
        value.idle_timeout_ms = idleTimeoutMilliseconds
        value.drain_timeout_ms = drainTimeoutMilliseconds
        value.stop_timeout_ms = stopTimeoutMilliseconds
        value.response_write_timeout_ms = responseWriteTimeoutMilliseconds
        value.request_stream_max_chunk_bytes = requestStreamMaxChunkBytes
        value.request_stream_max_trailer_bytes = requestStreamMaxTrailerBytes
        value.request_stream_max_retained_bytes = requestStreamMaxRetainedBytes
        value.request_stream_max_total_retained_bytes = requestStreamMaxTotalRetainedBytes
        value.response_stream_max_chunk_bytes = responseStreamMaxChunkBytes
        value.response_stream_max_trailer_bytes = responseStreamMaxTrailerBytes
        value.response_stream_max_retained_bytes = responseStreamMaxRetainedBytes
        value.response_stream_max_total_retained_bytes = responseStreamMaxTotalRetainedBytes
        return value
    }
}
