public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypescriptCodeParameters: Hashable, Sendable, JSON.Coded {
        public var features: [Lithic.RuleFeature]
        public var code: String

        public init(features: [Lithic.RuleFeature], code: String) {
            self.features = features
            self.code = code
        }
    }
}
