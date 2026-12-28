public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardholderAuthentication: Hashable, Sendable, JSON.Coded {
        public var authenticationResult: Lithic.CardholderAuthentication.AuthenticationResult
        public var authenticationMethod: Lithic.CardholderAuthentication.AuthenticationMethod
        public var decisionMadeBy: Lithic.CardholderAuthentication.DecisionMadeBy
        public var liabilityShift: Lithic.CardholderAuthentication.LiabilityShift
        public var threeDsAuthenticationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            authenticationResult: Lithic.CardholderAuthentication.AuthenticationResult,
            authenticationMethod: Lithic.CardholderAuthentication.AuthenticationMethod,
            decisionMadeBy: Lithic.CardholderAuthentication.DecisionMadeBy,
            liabilityShift: Lithic.CardholderAuthentication.LiabilityShift,
            threeDsAuthenticationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.authenticationResult = authenticationResult
            self.authenticationMethod = authenticationMethod
            self.decisionMadeBy = decisionMadeBy
            self.liabilityShift = liabilityShift
            self.threeDsAuthenticationToken = threeDsAuthenticationToken
        }
    }
}

extension Lithic.CardholderAuthentication.AuthenticationResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ATTEMPTS": .attempts
            case "DECLINE": .decline
            case "NONE": .none
            case "SUCCESS": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attempts: "ATTEMPTS"
        case .decline: "DECLINE"
        case .none: "NONE"
        case .success: "SUCCESS"
        case .other(let value): value
        }
    }
}

extension Lithic.CardholderAuthentication.AuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FRICTIONLESS": .frictionless
            case "CHALLENGE": .challenge
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .frictionless: "FRICTIONLESS"
        case .challenge: "CHALLENGE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Lithic.CardholderAuthentication.DecisionMadeBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMER_RULES": .customerRules
            case "CUSTOMER_ENDPOINT": .customerEndpoint
            case "LITHIC_DEFAULT": .lithicDefault
            case "LITHIC_RULES": .lithicRules
            case "NETWORK": .network
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerRules: "CUSTOMER_RULES"
        case .customerEndpoint: "CUSTOMER_ENDPOINT"
        case .lithicDefault: "LITHIC_DEFAULT"
        case .lithicRules: "LITHIC_RULES"
        case .network: "NETWORK"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.CardholderAuthentication.LiabilityShift {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "3DS_AUTHENTICATED": ._3DsAuthenticated
            case "TOKEN_AUTHENTICATED": .tokenAuthenticated
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._3DsAuthenticated: "3DS_AUTHENTICATED"
        case .tokenAuthenticated: "TOKEN_AUTHENTICATED"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Lithic.CardholderAuthentication {
    public enum AuthenticationResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attempts
        case decline
        case none
        case success
        case other(String)
    }
}

extension Lithic.CardholderAuthentication {
    public enum AuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frictionless
        case challenge
        case none
        case other(String)
    }
}

extension Lithic.CardholderAuthentication {
    public enum DecisionMadeBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerRules
        case customerEndpoint
        case lithicDefault
        case lithicRules
        case network
        case unknown
        case other(String)
    }
}

extension Lithic.CardholderAuthentication {
    public enum LiabilityShift: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _3DsAuthenticated
        case tokenAuthenticated
        case none
        case other(String)
    }
}
