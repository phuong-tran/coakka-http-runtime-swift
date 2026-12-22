import CCoAkkaManagedHost

public struct MonitorPolicy: Sendable {
    public var collection: MonitorCollection
    public var notification: MonitorNotification
    public var latency: MonitorLatency
    public var activeEventCapacity: UInt32
    public var aggregateCategories: MonitorCategories
    public var eventCategories: MonitorCategories

    public init(collection: MonitorCollection, notification: MonitorNotification = .poll,
                latency: MonitorLatency = .none, activeEventCapacity: UInt32 = 0,
                aggregateCategories: MonitorCategories = [], eventCategories: MonitorCategories = []) {
        self.collection = collection
        self.notification = notification
        self.latency = latency
        self.activeEventCapacity = activeEventCapacity
        self.aggregateCategories = aggregateCategories
        self.eventCategories = eventCategories
    }

    var native: coakka_http_host_monitor_policy_t {
        var result = coakka_http_host_monitor_policy_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_monitor_policy_t>.size)
        result.collection = collection.rawValue
        result.notification = notification.rawValue
        result.latency = latency.rawValue
        result.active_event_capacity = activeEventCapacity
        result.aggregate_categories = aggregateCategories.rawValue
        result.event_categories = eventCategories.rawValue
        return result
    }

    init(_ value: coakka_http_host_monitor_policy_t) {
        collection = MonitorCollection(rawValue: value.collection)
        notification = MonitorNotification(rawValue: value.notification)
        latency = MonitorLatency(rawValue: value.latency)
        activeEventCapacity = value.active_event_capacity
        aggregateCategories = MonitorCategories(rawValue: value.aggregate_categories)
        eventCategories = MonitorCategories(rawValue: value.event_categories)
    }
}

public struct MonitorConfig: Sendable {
    public let generation: UInt64
    public let collectionEpoch: UInt64
    public let changeSequence: UInt64
    public let epochStartedMonotonicNanoseconds: UInt64
    public let policyAppliedMonotonicNanoseconds: UInt64
    public let supportedCategories: MonitorCategories
    public let reservedEventCapacity: UInt32
    public let maxEventsPerRead: UInt32
    public let signalReserved: Bool
    public let fixedLatencyBuckets: Bool
    public let policy: MonitorPolicy

    init(_ value: coakka_http_host_monitor_config_t) {
        generation = value.generation
        collectionEpoch = value.collection_epoch
        changeSequence = value.change_sequence
        epochStartedMonotonicNanoseconds = value.epoch_started_monotonic_ns
        policyAppliedMonotonicNanoseconds = value.policy_applied_monotonic_ns
        supportedCategories = MonitorCategories(rawValue: value.supported_categories)
        reservedEventCapacity = value.reserved_event_capacity
        maxEventsPerRead = value.max_events_per_read
        signalReserved = value.signal_reserved != 0
        fixedLatencyBuckets = value.fixed_latency_buckets != 0
        policy = MonitorPolicy(value.policy)
    }
}

public struct MonitorApplyOutcome: Sendable {
    public let reason: UInt32
    public let actual: UInt64
    public let limit: UInt64
    public let changed: Bool
    public let effective: MonitorConfig

    init(_ value: coakka_http_host_monitor_apply_outcome_t) {
        reason = value.reason
        actual = value.actual
        limit = value.limit
        changed = value.changed != 0
        effective = MonitorConfig(value.effective)
    }
}

public struct MonitorExchange: Sendable {
    public let slot: UInt64
    public let generation: UInt64

    init(_ value: coakka_http_host_exchange_t) {
        slot = value.slot
        generation = value.generation
    }
}

public struct MonitorEvent: Sendable {
    public let kind: UInt32
    public let sequence: UInt64
    public let changeSequence: UInt64
    public let configGeneration: UInt64
    public let collectionEpoch: UInt64
    public let observedMonotonicNanoseconds: UInt64
    public let category: MonitorCategories
    public let failureReason: UInt32
    public let queueScope: UInt32
    public let queueDepth: UInt32
    public let queueCapacity: UInt32
    public let exchange: MonitorExchange

    init(_ value: coakka_http_host_monitor_event_t) {
        kind = value.kind
        sequence = value.sequence
        changeSequence = value.change_sequence
        configGeneration = value.config_generation
        collectionEpoch = value.collection_epoch
        observedMonotonicNanoseconds = value.observed_monotonic_ns
        category = MonitorCategories(rawValue: value.category)
        failureReason = value.failure_reason
        queueScope = value.queue_scope
        queueDepth = value.queue_depth
        queueCapacity = value.queue_capacity
        exchange = MonitorExchange(value.exchange)
    }
}

public struct MonitorPage: Sendable {
    public let oldestSequence: UInt64
    public let latestSequence: UInt64
    public let overwrittenEvents: UInt64
    public let remainingEvents: UInt64
    public let events: [MonitorEvent]

    init(_ value: coakka_http_host_monitor_page_t, events: [MonitorEvent]) {
        oldestSequence = value.oldest_sequence
        latestSequence = value.latest_sequence
        overwrittenEvents = value.overwritten_events
        remainingEvents = value.remaining_events
        self.events = events
    }
}

public struct MonitorFailureCount: Sendable {
    public let reason: UInt32
    public let count: UInt64

    init(_ value: coakka_http_host_monitor_failure_count_t) {
        reason = value.reason
        count = value.count
    }
}

public struct MonitorLatencyBucket: Sendable {
    public let upperBoundNanoseconds: UInt64
    public let count: UInt64

    init(_ value: coakka_http_host_monitor_latency_bucket_t) {
        upperBoundNanoseconds = value.upper_bound_ns
        count = value.count
    }
}

public struct MonitorDetails: Sendable {
    public let collecting: Bool
    public let stale: Bool
    public let partial: Bool
    public let snapshotSequence: UInt64
    public let observedMonotonicNanoseconds: UInt64
    public let collectedChangeSequence: UInt64
    public let admittedRequests: UInt64
    public let requestBytes: UInt64
    public let exchangeCompleted: UInt64
    public let exchangeFailed: UInt64
    public let exchangeTimedOut: UInt64
    public let exchangeDisconnected: UInt64
    public let exchangeCancelled: UInt64
    public let responseStatusFamily: [UInt64]
    public let retainedEvents: UInt64
    public let overwrittenEvents: UInt64
    public let droppedEvents: UInt64
    public let signalNotifications: UInt64
    public let coalescedSignals: UInt64
    public let signalFailures: UInt64
    public let config: MonitorConfig
    public let health: ServiceHealth
    public let failureCounts: [MonitorFailureCount]
    public let latencyBuckets: [MonitorLatencyBucket]

    init(_ value: coakka_http_host_monitor_snapshot_t) {
        collecting = value.collecting != 0
        stale = value.stale != 0
        partial = value.partial != 0
        snapshotSequence = value.snapshot_sequence
        observedMonotonicNanoseconds = value.observed_monotonic_ns
        collectedChangeSequence = value.collected_change_sequence
        admittedRequests = value.admitted_requests
        requestBytes = value.request_bytes
        exchangeCompleted = value.exchange_completed
        exchangeFailed = value.exchange_failed
        exchangeTimedOut = value.exchange_timed_out
        exchangeDisconnected = value.exchange_disconnected
        exchangeCancelled = value.exchange_cancelled
        responseStatusFamily = [value.response_status_family.0, value.response_status_family.1, value.response_status_family.2, value.response_status_family.3, value.response_status_family.4]
        retainedEvents = value.retained_events
        overwrittenEvents = value.overwritten_events
        droppedEvents = value.dropped_events
        signalNotifications = value.signal_notifications
        coalescedSignals = value.coalesced_signals
        signalFailures = value.signal_failures
        config = MonitorConfig(value.config)
        health = ServiceHealth(value.health)
        failureCounts = withUnsafeBytes(of: value.failure_counts) { storage in
            storage.bindMemory(to: coakka_http_host_monitor_failure_count_t.self)
                .prefix(Int(value.failure_count)).map(MonitorFailureCount.init)
        }
        latencyBuckets = withUnsafeBytes(of: value.latency_buckets) { storage in
            storage.bindMemory(to: coakka_http_host_monitor_latency_bucket_t.self)
                .prefix(Int(value.latency_bucket_count)).map(MonitorLatencyBucket.init)
        }
    }
}
