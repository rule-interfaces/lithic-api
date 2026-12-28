public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRuleCardTagEntity: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.AuthRuleCardTagEntity.TypeValue
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
            self.type = .cardTag
        }

        private init(type: Lithic.AuthRuleCardTagEntity.TypeValue, key: String, value: String) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension Lithic.AuthRuleCardTagEntity.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.AuthRuleCardTagEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cardTag = "CARD_TAG"
    }
}
