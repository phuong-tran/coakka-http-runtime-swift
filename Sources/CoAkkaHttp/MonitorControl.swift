import CCoAkkaManagedHost
import Foundation

extension HttpService {
    public var monitorEnabled: Bool {
        get throws { try lock.withLock { coakka_managed_monitor_enabled(try handle()) != 0 } }
    }

    public func readMonitorConfig() throws -> MonitorConfig {
        try lock.withLock {
            var result = coakka_http_host_monitor_config_t()
            try Self.check(coakka_managed_monitor_config(try handle(), &result))
            return MonitorConfig(result)
        }
    }

    /// Inspect the effective configuration even after a policy refusal.
    public func applyMonitorPolicy(expectedGeneration: UInt64, policy: MonitorPolicy) throws -> MonitorApplyOutcome {
        try lock.withLock {
            var input = policy.native
            var result = coakka_http_host_monitor_apply_outcome_t()
            try Self.check(coakka_managed_monitor_apply(try handle(), expectedGeneration, &input, &result))
            return MonitorApplyOutcome(result)
        }
    }

    /// Read after a sequence number. Core receives the original maximum, including
    /// out-of-range values. Only the caller-owned buffer is bounded here.
    public func readMonitorEvents(afterSequence: UInt64, maximumEvents: UInt32) throws -> MonitorPage {
        try lock.withLock {
            let capacity = min(maximumEvents, 64)
            var events = [coakka_http_host_monitor_event_t](repeating: .init(), count: max(1, Int(capacity)))
            var page = coakka_http_host_monitor_page_t()
            try Self.check(coakka_managed_monitor_read(
                try handle(), afterSequence, maximumEvents, &events, capacity, &page))
            guard page.count <= capacity else { throw CoreStatus.capacityExhausted }
            return MonitorPage(page, events: events.prefix(Int(page.count)).map(MonitorEvent.init))
        }
    }

    public func readMonitorDetails() throws -> MonitorDetails {
        try lock.withLock {
            var result = coakka_http_host_monitor_snapshot_t()
            try Self.check(coakka_managed_monitor_details(try handle(), &result))
            guard result.failure_count <= 48, result.latency_bucket_count <= 16 else {
                throw CoreStatus.capacityExhausted
            }
            return MonitorDetails(result)
        }
    }

    /// One waiter per service. A wakeup tells the caller to read the next snapshot or page.
    public func waitMonitor(timeoutMilliseconds: UInt64) throws -> CoreStatus {
        let current = try acquireReader(monitorReader)
        defer { monitorReader.unlock() }
        return CoreStatus(rawValue: coakka_managed_monitor_wait(current, timeoutMilliseconds))
    }

    public func interruptMonitor() throws -> CoreStatus {
        try lock.withLock { CoreStatus(rawValue: coakka_managed_monitor_interrupt(try handle())) }
    }

    public func interruptRequests() throws -> CoreStatus {
        try lock.withLock { CoreStatus(rawValue: coakka_managed_interrupt_requests(try handle())) }
    }
}
