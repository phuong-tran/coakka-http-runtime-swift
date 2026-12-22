import CCoAkkaManagedHost

public struct HttpCapabilities: OptionSet, Sendable {
    public let rawValue: UInt64
    public init(rawValue: UInt64) { self.rawValue = rawValue }

    public static let inbound = Self(rawValue: 1)
    public static let tls = Self(rawValue: 2)
    public static let mutualTLS = Self(rawValue: 4)
    public static let gzip = Self(rawValue: 8)
    public static let requestStream = Self(rawValue: 16)
    public static let responseStream = Self(rawValue: 32)
    public static let responseTrailers = Self(rawValue: 64)
    public static let responseWriteTimeout = Self(rawValue: 128)
    public static let serverSentEvents = Self(rawValue: 256)
    public static let webSocket = Self(rawValue: 512)
    public static let http2 = Self(rawValue: 1024)
    public static let http3 = Self(rawValue: 2048)
    public static let staticFiles = Self(rawValue: 4096)
    public static let applicationFiles = Self(rawValue: 8192)
    public static let outbound = Self(rawValue: 16384)
    public static let routeRebind = Self(rawValue: 32768)
    public static let outboundLogicalTarget = Self(rawValue: 65536)
    public static let staticFrontend = Self(rawValue: 131072)
    public static let health = Self(rawValue: 262144)
    public static let monitor = Self(rawValue: 524288)
    public static let routePublication = Self(rawValue: 1048576)
    public static let all = Self(rawValue: 2097151)
}

public enum CPUPolicy: UInt32, Sendable {
    case automatic = 0
    case single = 1
}

/// Enable gzip. Core selects sizes and compression level for zero fields.
public struct CompressionOptions: Sendable {
    public var minimumBodyBytes: UInt64
    public var maximumBodyBytes: UInt64
    public var maximumEncodedBytes: UInt64
    public var workspaceBytes: UInt64
    public var gzipLevel: Int32

    public init(
        minimumBodyBytes: UInt64 = 0,
        maximumBodyBytes: UInt64 = 0,
        maximumEncodedBytes: UInt64 = 0,
        workspaceBytes: UInt64 = 0,
        gzipLevel: Int32 = 0
    ) {
        self.minimumBodyBytes = minimumBodyBytes
        self.maximumBodyBytes = maximumBodyBytes
        self.maximumEncodedBytes = maximumEncodedBytes
        self.workspaceBytes = workspaceBytes
        self.gzipLevel = gzipLevel
    }
}

public struct InspectionOptions: Sendable {
    public var runtimeInstanceID: UInt64
    public var runtimeGeneration: UInt64
    public var bearerFile: String
    public var allowPlaintextLoopback: Bool

    public init(
        runtimeInstanceID: UInt64,
        runtimeGeneration: UInt64,
        bearerFile: String,
        allowPlaintextLoopback: Bool = false
    ) {
        self.runtimeInstanceID = runtimeInstanceID
        self.runtimeGeneration = runtimeGeneration
        self.bearerFile = bearerFile
        self.allowPlaintextLoopback = allowPlaintextLoopback
    }
}

/// Omitting successful buffered completions still requires consuming failures,
/// streaming terminals and any terminals for retired bindings.
public struct ServiceOptions: Sendable {
    public var compression: CompressionOptions?
    public var inspection: InspectionOptions?
    public var maxTotalStaticAssets: UInt32
    public var useIoUring: Bool
    public var reserveWebSocket: Bool
    public var omitBufferedSuccessEvents: Bool

    public init(
        compression: CompressionOptions? = nil,
        inspection: InspectionOptions? = nil,
        maxTotalStaticAssets: UInt32 = 0,
        useIoUring: Bool = false,
        reserveWebSocket: Bool = false,
        omitBufferedSuccessEvents: Bool = false
    ) {
        self.compression = compression
        self.inspection = inspection
        self.maxTotalStaticAssets = maxTotalStaticAssets
        self.useIoUring = useIoUring
        self.reserveWebSocket = reserveWebSocket
        self.omitBufferedSuccessEvents = omitBufferedSuccessEvents
    }
}

public struct MonitorCollection: RawRepresentable, Equatable, Sendable {
    public let rawValue: UInt32
    public init(rawValue: UInt32) { self.rawValue = rawValue }

    public static let disabled = Self(rawValue: 0)
    public static let aggregates = Self(rawValue: 1)
    public static let aggregatesAndEvents = Self(rawValue: 2)
}

public struct MonitorNotification: RawRepresentable, Equatable, Sendable {
    public let rawValue: UInt32
    public init(rawValue: UInt32) { self.rawValue = rawValue }

    public static let poll = Self(rawValue: 0)
    public static let signal = Self(rawValue: 1)
}

public struct MonitorLatency: RawRepresentable, Equatable, Sendable {
    public let rawValue: UInt32
    public init(rawValue: UInt32) { self.rawValue = rawValue }

    public static let none = Self(rawValue: 0)
    public static let fixed = Self(rawValue: 1)
}
