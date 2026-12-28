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
    public struct InstallmentPlanResponse: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var numInstallments: Int64
        public var principalAmount: Int64
        public var feeAmount: Int64
        public var installmentPlanTotal: Int64
        public var totalPaid: Int64
        public var installmentsPaid: Int64
        public var installmentsOutstanding: Int64
        public var state: Lithic.InstallmentPlanResponse.State
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var sourceType: Lithic.InstallmentPlanResponse.SourceType
        public var sourceId: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var installments: [Lithic.Installment]
        public var installmentPlanAdjustment: Int64
        public var currency: String
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var sourceAmounts: Lithic.TransactionCategoryBalances?

        public init(
            token: String,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            numInstallments: Int64,
            principalAmount: Int64,
            feeAmount: Int64,
            installmentPlanTotal: Int64,
            totalPaid: Int64,
            installmentsPaid: Int64,
            installmentsOutstanding: Int64,
            state: Lithic.InstallmentPlanResponse.State,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            sourceType: Lithic.InstallmentPlanResponse.SourceType,
            sourceId: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            installments: [Lithic.Installment],
            installmentPlanAdjustment: Int64,
            currency: String,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            sourceAmounts: Lithic.TransactionCategoryBalances? = nil
        ) {
            self.token = token
            self.financialAccountToken = financialAccountToken
            self.numInstallments = numInstallments
            self.principalAmount = principalAmount
            self.feeAmount = feeAmount
            self.installmentPlanTotal = installmentPlanTotal
            self.totalPaid = totalPaid
            self.installmentsPaid = installmentsPaid
            self.installmentsOutstanding = installmentsOutstanding
            self.state = state
            self.startDate = startDate
            self.sourceType = sourceType
            self.sourceId = sourceId
            self.created = created
            self.updated = updated
            self.installments = installments
            self.installmentPlanAdjustment = installmentPlanAdjustment
            self.currency = currency
            self.closedAt = closedAt
            self.sourceAmounts = sourceAmounts
        }
    }
}

extension Lithic.InstallmentPlanResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "ACTIVE": .active
            case "REBUILD_IN_PROGRESS": .rebuildInProgress
            case "FULLY_PAID": .fullyPaid
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .active: "ACTIVE"
        case .rebuildInProgress: "REBUILD_IN_PROGRESS"
        case .fullyPaid: "FULLY_PAID"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Lithic.InstallmentPlanResponse.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNPAID_BALANCE": .unpaidBalance
            case "TRANSACTION": .transaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unpaidBalance: "UNPAID_BALANCE"
        case .transaction: "TRANSACTION"
        case .other(let value): value
        }
    }
}

extension Lithic.InstallmentPlanResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case rebuildInProgress
        case fullyPaid
        case cancelled
        case other(String)
    }
}

extension Lithic.InstallmentPlanResponse {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unpaidBalance
        case transaction
        case other(String)
    }
}
