public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HoldTransaction: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let family: Lithic.HoldTransaction.Family
        public var result: Lithic.HoldTransaction.Result
        public var status: Lithic.HoldTransaction.Status
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var pendingAmount: Int64
        public var currency: String
        public var events: [Lithic.HoldEvent]
        public var userDefinedId: String?
        public var expirationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            result: Lithic.HoldTransaction.Result,
            status: Lithic.HoldTransaction.Status,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            pendingAmount: Int64,
            currency: String,
            events: [Lithic.HoldEvent],
            userDefinedId: String? = nil,
            expirationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.result = result
            self.status = status
            self.financialAccountToken = financialAccountToken
            self.pendingAmount = pendingAmount
            self.currency = currency
            self.events = events
            self.userDefinedId = userDefinedId
            self.expirationDatetime = expirationDatetime
            self.family = .hold
        }

        private init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            family: Lithic.HoldTransaction.Family,
            result: Lithic.HoldTransaction.Result,
            status: Lithic.HoldTransaction.Status,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            pendingAmount: Int64,
            currency: String,
            events: [Lithic.HoldEvent],
            userDefinedId: String?,
            expirationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.family = family
            self.result = result
            self.status = status
            self.financialAccountToken = financialAccountToken
            self.pendingAmount = pendingAmount
            self.currency = currency
            self.events = events
            self.userDefinedId = userDefinedId
            self.expirationDatetime = expirationDatetime
        }
    }
}

extension Lithic.HoldTransaction.Family {
    public var description: String { rawValue }
}

extension Lithic.HoldTransaction.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Lithic.HoldTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SETTLED": .settled
            case "EXPIRED": .expired
            case "VOIDED": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .settled: "SETTLED"
        case .expired: "EXPIRED"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension Lithic.HoldTransaction {
    public enum Family: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hold = "HOLD"
    }
}

extension Lithic.HoldTransaction {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.HoldTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case settled
        case expired
        case voided
        case other(String)
    }
}
