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
    public struct FinancialAccountTransaction: Hashable, Sendable, JSON.Coded {
        public var category: Lithic.FinancialAccountTransaction.Category
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currency: String
        public var descriptor: String
        public var events: [Lithic.FinancialEvent]
        public var pendingAmount: Int64
        public var result: Lithic.FinancialAccountTransaction.Result
        public var settledAmount: Int64
        public var status: Lithic.FinancialAccountTransaction.Status
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            category: Lithic.FinancialAccountTransaction.Category,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            currency: String,
            descriptor: String,
            events: [Lithic.FinancialEvent],
            pendingAmount: Int64,
            result: Lithic.FinancialAccountTransaction.Result,
            settledAmount: Int64,
            status: Lithic.FinancialAccountTransaction.Status,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.category = category
            self.created = created
            self.currency = currency
            self.descriptor = descriptor
            self.events = events
            self.pendingAmount = pendingAmount
            self.result = result
            self.settledAmount = settledAmount
            self.status = status
            self.token = token
            self.updated = updated
        }
    }
}

extension Lithic.FinancialAccountTransaction.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH": .ach
            case "CARD": .card
            case "INTERNAL": .`internal`
            case "TRANSFER": .transfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ACH"
        case .card: "CARD"
        case .`internal`: "INTERNAL"
        case .transfer: "TRANSFER"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialAccountTransaction.Result {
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

extension Lithic.FinancialAccountTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECLINED": .declined
            case "EXPIRED": .expired
            case "PENDING": .pending
            case "RETURNED": .returned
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
        case .returned: "RETURNED"
        case .settled: "SETTLED"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialAccountTransaction {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case card
        case `internal`
        case transfer
        case other(String)
    }
}

extension Lithic.FinancialAccountTransaction {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.FinancialAccountTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case declined
        case expired
        case pending
        case returned
        case settled
        case voided
        case other(String)
    }
}
