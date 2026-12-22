import CCoAkkaManagedHost

public enum APISchemaKind: UInt32, Sendable {
    case boolean = 1
    case integer = 2
    case number = 3
    case string = 4
    case bytes = 5
    case object = 6
    case array = 7
    case reference = 8
}

public enum APIParameterLocation: UInt32, Sendable {
    case path = 1
    case query = 2
    case header = 3
    case cookie = 4
}

public enum APIAdditionalProperties: UInt32, Sendable {
    case unspecified = 0
    case forbid = 1
    case allow = 2
}

public enum APIResponseSelector: UInt32, Sendable {
    case status = 1
    case defaultResponse = 2
}

public struct APIExample: Sendable {
    public var name: String?
    public var summary: String?
    public var value: String?

    public init(
        name: String? = nil,
        summary: String? = nil,
        value: String? = nil
    ) {
        self.name = name
        self.summary = summary
        self.value = value
    }
}

public struct APISchemaProperty: Sendable {
    public var required: Bool
    public var name: String?
    public var description: String?
    public var schema: APISchema?

    public init(
        required: Bool = false,
        name: String? = nil,
        description: String? = nil,
        schema: APISchema? = nil
    ) {
        self.required = required
        self.name = name
        self.description = description
        self.schema = schema
    }
}

/// Immutable nodes allow nested array and object schemas without borrowed Swift storage.
public final class APISchema: Sendable {
    public let kind: APISchemaKind
    public let format: String?
    public let reference: String?
    public let enumValues: [String]
    public let additionalProperties: APIAdditionalProperties
    public let items: APISchema?
    public let properties: [APISchemaProperty]
    public let nullable: Bool?

    public init(
        kind: APISchemaKind,
        format: String? = nil,
        reference: String? = nil,
        enumValues: [String] = [],
        additionalProperties: APIAdditionalProperties = .unspecified,
        items: APISchema? = nil,
        properties: [APISchemaProperty] = [],
        nullable: Bool? = nil
    ) {
        self.kind = kind
        self.format = format
        self.reference = reference
        self.enumValues = enumValues
        self.additionalProperties = additionalProperties
        self.items = items
        self.properties = properties
        self.nullable = nullable
    }
}

public struct APISchemaDefinition: Sendable {
    public var name: String?
    public var schema: APISchema?

    public init(
        name: String? = nil,
        schema: APISchema? = nil
    ) {
        self.name = name
        self.schema = schema
    }
}

public struct APIParameter: Sendable {
    public var location: APIParameterLocation
    public var name: String?
    public var description: String?
    public var schema: APISchema?
    public var examples: [APIExample]
    public var required: Bool

    public init(
        location: APIParameterLocation,
        name: String? = nil,
        description: String? = nil,
        schema: APISchema? = nil,
        examples: [APIExample] = [],
        required: Bool = false
    ) {
        self.location = location
        self.name = name
        self.description = description
        self.schema = schema
        self.examples = examples
        self.required = required
    }
}

public struct APIMediaType: Sendable {
    public var mediaType: String?
    public var schema: APISchema?
    public var examples: [APIExample]

    public init(
        mediaType: String? = nil,
        schema: APISchema? = nil,
        examples: [APIExample] = []
    ) {
        self.mediaType = mediaType
        self.schema = schema
        self.examples = examples
    }
}

public struct APIRequestBody: Sendable {
    public var required: Bool
    public var description: String?
    public var content: [APIMediaType]

    public init(
        required: Bool = false,
        description: String? = nil,
        content: [APIMediaType] = []
    ) {
        self.required = required
        self.description = description
        self.content = content
    }
}

public struct APIHeader: Sendable {
    public var name: String?
    public var description: String?
    public var schema: APISchema?
    public var examples: [APIExample]

    public init(
        name: String? = nil,
        description: String? = nil,
        schema: APISchema? = nil,
        examples: [APIExample] = []
    ) {
        self.name = name
        self.description = description
        self.schema = schema
        self.examples = examples
    }
}

public struct APIResponse: Sendable {
    public var selector: APIResponseSelector
    public var statusCode: UInt32
    public var description: String?
    public var headers: [APIHeader]
    public var content: [APIMediaType]

    public init(
        selector: APIResponseSelector = .status,
        statusCode: UInt32 = 0,
        description: String? = nil,
        headers: [APIHeader] = [],
        content: [APIMediaType] = []
    ) {
        self.selector = selector
        self.statusCode = statusCode
        self.description = description
        self.headers = headers
        self.content = content
    }
}

public struct APISecurityUse: Sendable {
    public var schemeReference: String?
    public var scopes: [String]

    public init(
        schemeReference: String? = nil,
        scopes: [String] = []
    ) {
        self.schemeReference = schemeReference
        self.scopes = scopes
    }
}

public struct APISecurityRequirement: Sendable {
    public var uses: [APISecurityUse]

    public init(
        uses: [APISecurityUse] = []
    ) {
        self.uses = uses
    }
}

public struct RouteAPIMetadata: Sendable {
    public var deprecated: Bool
    public var operationID: String?
    public var summary: String?
    public var description: String?
    public var tags: [String]
    public var parameters: [APIParameter]
    public var requestBody: APIRequestBody?
    public var responses: [APIResponse]
    public var securityRequirements: [APISecurityRequirement]
    public var schemaDefinitions: [APISchemaDefinition]

    public init(
        deprecated: Bool = false,
        operationID: String? = nil,
        summary: String? = nil,
        description: String? = nil,
        tags: [String] = [],
        parameters: [APIParameter] = [],
        requestBody: APIRequestBody? = nil,
        responses: [APIResponse] = [],
        securityRequirements: [APISecurityRequirement] = [],
        schemaDefinitions: [APISchemaDefinition] = []
    ) {
        self.deprecated = deprecated
        self.operationID = operationID
        self.summary = summary
        self.description = description
        self.tags = tags
        self.parameters = parameters
        self.requestBody = requestBody
        self.responses = responses
        self.securityRequirements = securityRequirements
        self.schemaDefinitions = schemaDefinitions
    }
}
