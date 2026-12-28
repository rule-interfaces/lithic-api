public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRuleCardEntity: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.AuthRuleCardEntity.TypeValue
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.token = token
            self.type = .card
        }

        private init(type: Lithic.AuthRuleCardEntity.TypeValue, token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.type = type
            self.token = token
        }
    }
}

extension Lithic.AuthRuleCardEntity.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.AuthRuleCardEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case card = "CARD"
    }
}
