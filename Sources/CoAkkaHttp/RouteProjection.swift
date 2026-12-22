import CCoAkkaManagedHost

extension APIExample {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_example_t {
        var result = coakka_http_host_api_example_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_example_t>.size)
        result.name = try storage.add(name)
        result.summary = try storage.add(summary)
        result.value = try storage.add(value)
        return result
    }
}

extension APISchemaProperty {
    func native(_ storage: NativeArguments, depth: Int = 0) throws -> coakka_http_host_api_schema_property_t {
        var result = coakka_http_host_api_schema_property_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_schema_property_t>.size)
        result.required = required ? 1 : 0
        result.name = try storage.add(name)
        result.description = try storage.add(description)
        if let schema {
            result.schema = try storage.keep(schema.native(storage, depth: depth + 1))
        }
        return result
    }
}

extension APISchema {
    func native(_ storage: NativeArguments, depth: Int = 0) throws -> coakka_http_host_api_schema_t {
        guard depth <= 128 else { throw CoreStatus.capacityExhausted }
        var result = coakka_http_host_api_schema_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_schema_t>.size)
        result.kind = kind.rawValue
        result.format = try storage.add(format)
        result.reference = try storage.add(reference)
        result.enum_values = try storage.map(enumValues) { try storage.add($0) }
        result.enum_value_count = UInt32(enumValues.count)
        result.additional_properties = additionalProperties.rawValue
        if let items {
            result.items = try storage.keep(items.native(storage, depth: depth + 1))
        }
        result.properties = try storage.map(properties) { try $0.native(storage, depth: depth) }
        result.property_count = UInt32(properties.count)
        if let nullable {
            result.has_nullable = 1
            result.nullable = nullable ? 1 : 0
        }
        return result
    }
}

extension APISchemaDefinition {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_schema_definition_t {
        var result = coakka_http_host_api_schema_definition_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_schema_definition_t>.size)
        result.name = try storage.add(name)
        if let schema {
            result.schema = try storage.keep(schema.native(storage))
        }
        return result
    }
}

extension APIParameter {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_parameter_t {
        var result = coakka_http_host_api_parameter_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_parameter_t>.size)
        result.location = location.rawValue
        result.name = try storage.add(name)
        result.description = try storage.add(description)
        if let schema {
            result.schema = try storage.keep(schema.native(storage))
        }
        result.examples = try storage.map(examples) { try $0.native(storage) }
        result.example_count = UInt32(examples.count)
        result.required = required ? 1 : 0
        return result
    }
}

extension APIMediaType {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_media_type_t {
        var result = coakka_http_host_api_media_type_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_media_type_t>.size)
        result.media_type = try storage.add(mediaType)
        if let schema {
            result.schema = try storage.keep(schema.native(storage))
        }
        result.examples = try storage.map(examples) { try $0.native(storage) }
        result.example_count = UInt32(examples.count)
        return result
    }
}

extension APIRequestBody {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_request_body_t {
        var result = coakka_http_host_api_request_body_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_request_body_t>.size)
        result.required = required ? 1 : 0
        result.description = try storage.add(description)
        result.content = try storage.map(content) { try $0.native(storage) }
        result.content_count = UInt32(content.count)
        return result
    }
}

extension APIHeader {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_header_t {
        var result = coakka_http_host_api_header_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_header_t>.size)
        result.name = try storage.add(name)
        result.description = try storage.add(description)
        if let schema {
            result.schema = try storage.keep(schema.native(storage))
        }
        result.examples = try storage.map(examples) { try $0.native(storage) }
        result.example_count = UInt32(examples.count)
        return result
    }
}

extension APIResponse {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_response_t {
        var result = coakka_http_host_api_response_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_response_t>.size)
        result.selector = selector.rawValue
        result.status_code = statusCode
        result.description = try storage.add(description)
        result.headers = try storage.map(headers) { try $0.native(storage) }
        result.header_count = UInt32(headers.count)
        result.content = try storage.map(content) { try $0.native(storage) }
        result.content_count = UInt32(content.count)
        return result
    }
}

extension APISecurityUse {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_security_use_t {
        var result = coakka_http_host_api_security_use_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_security_use_t>.size)
        result.scheme_reference = try storage.add(schemeReference)
        result.scopes = try storage.map(scopes) { try storage.add($0) }
        result.scope_count = UInt32(scopes.count)
        return result
    }
}

extension APISecurityRequirement {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_api_security_requirement_t {
        var result = coakka_http_host_api_security_requirement_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_api_security_requirement_t>.size)
        result.uses = try storage.map(uses) { try $0.native(storage) }
        result.use_count = UInt32(uses.count)
        return result
    }
}

extension RouteAPIMetadata {
    func native(_ storage: NativeArguments) throws -> coakka_http_host_route_api_metadata_t {
        var result = coakka_http_host_route_api_metadata_t()
        result.struct_size = UInt32(MemoryLayout<coakka_http_host_route_api_metadata_t>.size)
        result.deprecated = deprecated ? 1 : 0
        result.operation_id = try storage.add(operationID)
        result.summary = try storage.add(summary)
        result.description = try storage.add(description)
        result.tags = try storage.map(tags) { try storage.add($0) }
        result.tag_count = UInt32(tags.count)
        result.parameters = try storage.map(parameters) { try $0.native(storage) }
        result.parameter_count = UInt32(parameters.count)
        if let requestBody {
            result.request_body = try storage.keep(requestBody.native(storage))
        }
        result.responses = try storage.map(responses) { try $0.native(storage) }
        result.response_count = UInt32(responses.count)
        result.security_requirements = try storage.map(securityRequirements) { try $0.native(storage) }
        result.security_requirement_count = UInt32(securityRequirements.count)
        result.schema_definitions = try storage.map(schemaDefinitions) { try $0.native(storage) }
        result.schema_definition_count = UInt32(schemaDefinitions.count)
        return result
    }
}
