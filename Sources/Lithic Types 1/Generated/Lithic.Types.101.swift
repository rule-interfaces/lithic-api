public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRuleAccountEntity: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.AuthRuleAccountEntity.TypeValue
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.token = token
            self.type = .account
        }

        private init(type: Lithic.AuthRuleAccountEntity.TypeValue, token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.type = type
            self.token = token
        }
    }
}

extension Lithic.AuthRuleAccountEntity.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.AuthRuleAccountEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account = "ACCOUNT"
    }
}
