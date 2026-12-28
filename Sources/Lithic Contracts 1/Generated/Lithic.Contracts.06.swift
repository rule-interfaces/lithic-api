public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var spendLimits: LithicContracts1.V1.Accounts.SpendLimits { get }
            var signals: LithicContracts1.V1.Accounts.Signals { get }
            func list(_ query: LithicContracts1.V1.Accounts.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.Accounts.Reply.List
            func get(accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.AccountConfiguration
            func update(accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Accounts.Request.Update) async throws(Lithic.Failure) -> Lithic.AccountConfiguration
        }
    }
}

extension LithicContracts1.V1.Accounts: HTTP.Interface {}

extension LithicContracts1.V1.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        HTTP.Query.form(LithicContracts1.V1.Accounts.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts1.V1.Accounts.Request.Update.self)
    }
}

extension LithicContracts1.V1.Accounts {
    public enum Request {}
}

extension LithicContracts1.V1.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var dailySpendLimit: Int64?
        public var lifetimeSpendLimit: Int64?
        public var monthlySpendLimit: Int64?
        public var state: LithicContracts1.V1.Accounts.Request.Update.State?
        public var substatus: LithicContracts1.V1.Accounts.Request.Update.Substatus?
        public var comment: String?

        public init(
            dailySpendLimit: Int64? = nil,
            lifetimeSpendLimit: Int64? = nil,
            monthlySpendLimit: Int64? = nil,
            state: LithicContracts1.V1.Accounts.Request.Update.State? = nil,
            substatus: LithicContracts1.V1.Accounts.Request.Update.Substatus? = nil,
            comment: String? = nil
        ) {
            self.dailySpendLimit = dailySpendLimit
            self.lifetimeSpendLimit = lifetimeSpendLimit
            self.monthlySpendLimit = monthlySpendLimit
            self.state = state
            self.substatus = substatus
            self.comment = comment
        }
    }
}

extension LithicContracts1.V1.Accounts {
    public enum Reply {}
}

extension LithicContracts1.V1.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.AccountConfiguration]
        public var hasMore: Bool

        public init(data: [Lithic.AccountConfiguration], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.Accounts.Request.Update.State {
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

extension LithicContracts1.V1.Accounts.Request.Update.Substatus {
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

extension LithicContracts1.V1.Accounts.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case closed
        case other(String)
    }
}

extension LithicContracts1.V1.Accounts.Request.Update {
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
