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
    public struct ManagementOperationTransaction: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Lithic.ManagementOperationTransaction.Status
        public let family: Lithic.ManagementOperationTransaction.Family
        public var result: Lithic.ManagementOperationTransaction.Result
        public var category: Lithic.ManagementOperationTransaction.Category
        public var settledAmount: Int64
        public var pendingAmount: Int64
        public var currency: String
        public var events: [Lithic.ManagementOperationEvent]
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var direction: Lithic.ManagementOperationTransaction.Direction
        public var userDefinedId: String?
        public var transactionSeries: Lithic.TransactionSeries?
        public var externalResource: Lithic.ExternalResource?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.ManagementOperationTransaction.Status,
            result: Lithic.ManagementOperationTransaction.Result,
            category: Lithic.ManagementOperationTransaction.Category,
            settledAmount: Int64,
            pendingAmount: Int64,
            currency: String,
            events: [Lithic.ManagementOperationEvent],
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            direction: Lithic.ManagementOperationTransaction.Direction,
            userDefinedId: String? = nil,
            transactionSeries: Lithic.TransactionSeries? = nil,
            externalResource: Lithic.ExternalResource? = nil
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.result = result
            self.category = category
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.currency = currency
            self.events = events
            self.financialAccountToken = financialAccountToken
            self.direction = direction
            self.userDefinedId = userDefinedId
            self.transactionSeries = transactionSeries
            self.externalResource = externalResource
            self.family = .managementOperation
        }

        private init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.ManagementOperationTransaction.Status,
            family: Lithic.ManagementOperationTransaction.Family,
            result: Lithic.ManagementOperationTransaction.Result,
            category: Lithic.ManagementOperationTransaction.Category,
            settledAmount: Int64,
            pendingAmount: Int64,
            currency: String,
            events: [Lithic.ManagementOperationEvent],
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            direction: Lithic.ManagementOperationTransaction.Direction,
            userDefinedId: String?,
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
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.currency = currency
            self.events = events
            self.financialAccountToken = financialAccountToken
            self.direction = direction
            self.userDefinedId = userDefinedId
            self.transactionSeries = transactionSeries
            self.externalResource = externalResource
        }
    }
}

extension Lithic.ManagementOperationTransaction.Status {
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

extension Lithic.ManagementOperationTransaction.Family {
    public var description: String { rawValue }
}

extension Lithic.ManagementOperationTransaction.Result {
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

extension Lithic.ManagementOperationTransaction.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANAGEMENT_FEE": .managementFee
            case "MANAGEMENT_DISPUTE": .managementDispute
            case "MANAGEMENT_REWARD": .managementReward
            case "MANAGEMENT_ADJUSTMENT": .managementAdjustment
            case "MANAGEMENT_DISBURSEMENT": .managementDisbursement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managementFee: "MANAGEMENT_FEE"
        case .managementDispute: "MANAGEMENT_DISPUTE"
        case .managementReward: "MANAGEMENT_REWARD"
        case .managementAdjustment: "MANAGEMENT_ADJUSTMENT"
        case .managementDisbursement: "MANAGEMENT_DISBURSEMENT"
        case .other(let value): value
        }
    }
}

extension Lithic.ManagementOperationTransaction.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension Lithic.ManagementOperationTransaction {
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

extension Lithic.ManagementOperationTransaction {
    public enum Family: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managementOperation = "MANAGEMENT_OPERATION"
    }
}

extension Lithic.ManagementOperationTransaction {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.ManagementOperationTransaction {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managementFee
        case managementDispute
        case managementReward
        case managementAdjustment
        case managementDisbursement
        case other(String)
    }
}

extension Lithic.ManagementOperationTransaction {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}
