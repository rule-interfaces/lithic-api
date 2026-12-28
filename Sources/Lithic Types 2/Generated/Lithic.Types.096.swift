public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallmentPlanStatementInstallment: Hashable, Sendable, JSON.Coded {
        public var installmentNum: Int64
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var paymentDueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var amountDue: Int64
        public var amountDueDetails: Lithic.TransactionCategoryBalances
        public var amountPaid: Int64
        public var amountPaidDetails: Lithic.TransactionCategoryBalances
        public var amountOutstanding: Int64
        public var amountOutstandingDetails: Lithic.TransactionCategoryBalances
        public var payments: [Lithic.InstallmentPayment]
        public var dateAssessed: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var installmentAdjustment: Int64?

        public init(
            installmentNum: Int64,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            paymentDueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            amountDue: Int64,
            amountDueDetails: Lithic.TransactionCategoryBalances,
            amountPaid: Int64,
            amountPaidDetails: Lithic.TransactionCategoryBalances,
            amountOutstanding: Int64,
            amountOutstandingDetails: Lithic.TransactionCategoryBalances,
            payments: [Lithic.InstallmentPayment],
            dateAssessed: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            installmentAdjustment: Int64? = nil
        ) {
            self.installmentNum = installmentNum
            self.dueDate = dueDate
            self.paymentDueDate = paymentDueDate
            self.amountDue = amountDue
            self.amountDueDetails = amountDueDetails
            self.amountPaid = amountPaid
            self.amountPaidDetails = amountPaidDetails
            self.amountOutstanding = amountOutstanding
            self.amountOutstandingDetails = amountOutstandingDetails
            self.payments = payments
            self.dateAssessed = dateAssessed
            self.installmentAdjustment = installmentAdjustment
        }
    }
}
