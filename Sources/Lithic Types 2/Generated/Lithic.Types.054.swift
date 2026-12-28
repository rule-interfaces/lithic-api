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
    public struct BookTransferTransaction: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Lithic.BookTransferTransaction.Status
        public let family: Lithic.BookTransferTransaction.Family
        public var result: Lithic.BookTransferTransaction.Result
        public var category: Lithic.BookTransferTransaction.Category
        public var currency: String
        public var settledAmount: Int64
        public var pendingAmount: Int64
        public var events: [Lithic.BookTransferEvent]
        public var fromFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var toFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var externalId: String?
        public var transactionSeries: Lithic.TransactionSeries?
        public var externalResource: Lithic.ExternalResource?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.BookTransferTransaction.Status,
            result: Lithic.BookTransferTransaction.Result,
            category: Lithic.BookTransferTransaction.Category,
            currency: String,
            settledAmount: Int64,
            pendingAmount: Int64,
            events: [Lithic.BookTransferEvent],
            fromFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            toFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            externalId: String? = nil,
            transactionSeries: Lithic.TransactionSeries? = nil,
            externalResource: Lithic.ExternalResource? = nil
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.result = result
            self.category = category
            self.currency = currency
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.events = events
            self.fromFinancialAccountToken = fromFinancialAccountToken
            self.toFinancialAccountToken = toFinancialAccountToken
            self.externalId = externalId
            self.transactionSeries = transactionSeries
            self.externalResource = externalResource
            self.family = .transfer
        }

        private init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.BookTransferTransaction.Status,
            family: Lithic.BookTransferTransaction.Family,
            result: Lithic.BookTransferTransaction.Result,
            category: Lithic.BookTransferTransaction.Category,
            currency: String,
            settledAmount: Int64,
            pendingAmount: Int64,
            events: [Lithic.BookTransferEvent],
            fromFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            toFinancialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            externalId: String?,
            transactionSeries: Lithic.TransactionSeries?,
            externalResource: Lithic.ExternalResource?
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.family = family
            self.result = result
            self.category = category
            self.currency = currency
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.events = events
            self.fromFinancialAccountToken = fromFinancialAccountToken
            self.toFinancialAccountToken = toFinancialAccountToken
            self.externalId = externalId
            self.transactionSeries = transactionSeries
            self.externalResource = externalResource
        }
    }
}

extension Lithic.BookTransferTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SETTLED": .settled
            case "DECLINED": .declined
            case "REVERSED": .reversed
            case "CANCELED": .canceled
            case "RETURNED": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .settled: "SETTLED"
        case .declined: "DECLINED"
        case .reversed: "REVERSED"
        case .canceled: "CANCELED"
        case .returned: "RETURNED"
        case .other(let value): value
        }
    }
}

extension Lithic.BookTransferTransaction.Family {
    public var description: String { rawValue }
}

extension Lithic.BookTransferTransaction.Result {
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

extension Lithic.BookTransferTransaction.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADJUSTMENT": .adjustment
            case "BALANCE_OR_FUNDING": .balanceOrFunding
            case "DERECOGNITION": .derecognition
            case "DISPUTE": .dispute
            case "FEE": .fee
            case "INTERNAL": .`internal`
            case "REWARD": .reward
            case "PROGRAM_FUNDING": .programFunding
            case "PROGRAM_TRANSFER": .programTransfer
            case "TRANSFER": .transfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "ADJUSTMENT"
        case .balanceOrFunding: "BALANCE_OR_FUNDING"
        case .derecognition: "DERECOGNITION"
        case .dispute: "DISPUTE"
        case .fee: "FEE"
        case .`internal`: "INTERNAL"
        case .reward: "REWARD"
        case .programFunding: "PROGRAM_FUNDING"
        case .programTransfer: "PROGRAM_TRANSFER"
        case .transfer: "TRANSFER"
        case .other(let value): value
        }
    }
}

extension Lithic.BookTransferTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case settled
        case declined
        case reversed
        case canceled
        case returned
        case other(String)
    }
}

extension Lithic.BookTransferTransaction {
    public enum Family: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transfer = "TRANSFER"
    }
}

extension Lithic.BookTransferTransaction {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.BookTransferTransaction {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case balanceOrFunding
        case derecognition
        case dispute
        case fee
        case `internal`
        case reward
        case programFunding
        case programTransfer
        case transfer
        case other(String)
    }
}
