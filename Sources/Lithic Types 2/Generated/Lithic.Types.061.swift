public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRuleEntities: Hashable, Sendable, JSON.Coded {
        public var include: [Lithic.AuthRuleEntity]?
        public var exclude: [Lithic.AuthRuleEntity]?

        public init(include: [Lithic.AuthRuleEntity]? = nil, exclude: [Lithic.AuthRuleEntity]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}
