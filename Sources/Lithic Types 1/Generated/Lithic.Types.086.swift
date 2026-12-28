public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizationRuleResult: Hashable, Sendable, JSON.Coded {
        public var result: Lithic.TokenizationRuleResult.Result
        public var authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var explanation: String?

        public init(result: Lithic.TokenizationRuleResult.Result, authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil, explanation: String? = nil) {
            self.result = result
            self.authRuleToken = authRuleToken
            self.name = name
            self.explanation = explanation
        }
    }
}

extension Lithic.TokenizationRuleResult.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            case "REQUIRE_TFA": .requireTfa
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .requireTfa: "REQUIRE_TFA"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Lithic.TokenizationRuleResult {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case requireTfa
        case error
        case other(String)
    }
}
