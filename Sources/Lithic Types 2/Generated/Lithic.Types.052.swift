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
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currency: String?
        public var descriptor: String?
        public var events: [Lithic.FinancialEvent]?
        public var fromBalance: [Lithic.Balance]?
        public var pendingAmount: Int64?
        public var result: Lithic.Transfer.Result?
        public var settledAmount: Int64?
        public var status: Lithic.Transfer.Status?
        public var toBalance: [Lithic.Balance]?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            category: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currency: String? = nil,
            descriptor: String? = nil,
            events: [Lithic.FinancialEvent]? = nil,
            fromBalance: [Lithic.Balance]? = nil,
            pendingAmount: Int64? = nil,
            result: Lithic.Transfer.Result? = nil,
            settledAmount: Int64? = nil,
            status: Lithic.Transfer.Status? = nil,
            toBalance: [Lithic.Balance]? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.category = category
            self.created = created
            self.currency = currency
            self.descriptor = descriptor
            self.events = events
            self.fromBalance = fromBalance
            self.pendingAmount = pendingAmount
            self.result = result
            self.settledAmount = settledAmount
            self.status = status
            self.toBalance = toBalance
            self.token = token
            self.updated = updated
        }
    }
}

extension Lithic.Transfer.Result {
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

extension Lithic.Transfer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECLINED": .declined
            case "EXPIRED": .expired
            case "PENDING": .pending
            case "SETTLED": .settled
            case "VOIDED": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .declined: "DECLINED"
        case .expired: "EXPIRED"
        case .pending: "PENDING"
        case .settled: "SETTLED"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension Lithic.Transfer {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.Transfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case declined
        case expired
        case pending
        case settled
        case voided
        case other(String)
    }
}
