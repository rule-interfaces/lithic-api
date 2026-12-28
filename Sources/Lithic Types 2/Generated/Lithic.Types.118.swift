public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallmentPayment: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var amount: Int64
        public var amountDetails: Lithic.TransactionCategoryBalances
        public var isAdjustment: Bool?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, amount: Int64, amountDetails: Lithic.TransactionCategoryBalances, isAdjustment: Bool? = nil) {
            self.date = date
            self.amount = amount
            self.amountDetails = amountDetails
            self.isAdjustment = isAdjustment
        }
    }
}
