public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalResource: Hashable, Sendable, JSON.Coded {
        public var externalResourceType: Lithic.ExternalResource.ExternalResourceType
        public var externalResourceToken: String
        public var externalResourceSubToken: String?

        public init(externalResourceType: Lithic.ExternalResource.ExternalResourceType, externalResourceToken: String, externalResourceSubToken: String? = nil) {
            self.externalResourceType = externalResourceType
            self.externalResourceToken = externalResourceToken
            self.externalResourceSubToken = externalResourceSubToken
        }
    }
}

extension Lithic.ExternalResource.ExternalResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATEMENT": .statement
            case "COLLECTION": .collection
            case "DISPUTE": .dispute
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .statement: "STATEMENT"
        case .collection: "COLLECTION"
        case .dispute: "DISPUTE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.ExternalResource {
    public enum ExternalResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statement
        case collection
        case dispute
        case unknown
        case other(String)
    }
}
