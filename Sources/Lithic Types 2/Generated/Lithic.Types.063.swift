public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRuleFeatureState: Hashable, Sendable, JSON.Coded {
        public var evaluated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var features: [Lithic.SpendFeatureState]

        public init(evaluated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, features: [Lithic.SpendFeatureState]) {
            self.evaluated = evaluated
            self.features = features
        }
    }
}
