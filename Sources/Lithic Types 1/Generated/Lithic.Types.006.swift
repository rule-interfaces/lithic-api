public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountConfiguration: Hashable, Sendable, JSON.Coded {
        public var spendLimit: Lithic.AccountConfiguration.SpendLimit
        public var state: Lithic.AccountConfiguration.State
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var accountHolder: Lithic.AccountConfiguration.AccountHolder?
        public var authRuleTokens: [String]?
        public var cardholderCurrency: String?
        public var substatus: Lithic.AccountConfiguration.Substatus?
        public var comment: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            spendLimit: Lithic.AccountConfiguration.SpendLimit,
            state: Lithic.AccountConfiguration.State,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            accountHolder: Lithic.AccountConfiguration.AccountHolder? = nil,
            authRuleTokens: [String]? = nil,
            cardholderCurrency: String? = nil,
            substatus: Lithic.AccountConfiguration.Substatus? = nil,
            comment: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.spendLimit = spendLimit
            self.state = state
            self.token = token
            self.accountHolder = accountHolder
            self.authRuleTokens = authRuleTokens
            self.cardholderCurrency = cardholderCurrency
            self.substatus = substatus
            self.comment = comment
            self.created = created
        }
    }
}

extension Lithic.AccountConfiguration.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "PAUSED": .paused
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .paused: "PAUSED"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Lithic.AccountConfiguration.Substatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FRAUD_IDENTIFIED": .fraudIdentified
            case "SUSPICIOUS_ACTIVITY": .suspiciousActivity
            case "RISK_VIOLATION": .riskViolation
            case "END_USER_REQUEST": .endUserRequest
            case "ISSUER_REQUEST": .issuerRequest
            case "NOT_ACTIVE": .notActive
            case "INTERNAL_REVIEW": .internalReview
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fraudIdentified: "FRAUD_IDENTIFIED"
        case .suspiciousActivity: "SUSPICIOUS_ACTIVITY"
        case .riskViolation: "RISK_VIOLATION"
        case .endUserRequest: "END_USER_REQUEST"
        case .issuerRequest: "ISSUER_REQUEST"
        case .notActive: "NOT_ACTIVE"
        case .internalReview: "INTERNAL_REVIEW"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.AccountConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolder: Hashable, Sendable, JSON.Coded {
        public var businessAccountToken: String
        public var email: String
        public var phoneNumber: String
        public var token: String

        public init(businessAccountToken: String, email: String, phoneNumber: String, token: String) {
            self.businessAccountToken = businessAccountToken
            self.email = email
            self.phoneNumber = phoneNumber
            self.token = token
        }
    }
}

extension Lithic.AccountConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendLimit: Hashable, Sendable, JSON.Coded {
        public var daily: Int64
        public var lifetime: Int64
        public var monthly: Int64

        public init(daily: Int64, lifetime: Int64, monthly: Int64) {
            self.daily = daily
            self.lifetime = lifetime
            self.monthly = monthly
        }
    }
}

extension Lithic.AccountConfiguration {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case closed
        case other(String)
    }
}

extension Lithic.AccountConfiguration {
    public enum Substatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraudIdentified
        case suspiciousActivity
        case riskViolation
        case endUserRequest
        case issuerRequest
        case notActive
        case internalReview
        case other
        case otherValue(String)
    }
}
