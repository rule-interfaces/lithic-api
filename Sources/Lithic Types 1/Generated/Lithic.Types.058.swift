public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementTotals: Hashable, Sendable, JSON.Coded {
        public var payments: Int64
        public var purchases: Int64
        public var fees: Int64
        public var debits: Int64
        public var credits: Int64
        public var interest: Int64
        public var cashAdvances: Int64
        public var balanceTransfers: Int64
        public var paymentDetails: JSON?
        public var debitDetails: JSON?
        public var creditDetails: JSON?

        public init(
            payments: Int64,
            purchases: Int64,
            fees: Int64,
            debits: Int64,
            credits: Int64,
            interest: Int64,
            cashAdvances: Int64,
            balanceTransfers: Int64,
            paymentDetails: JSON? = nil,
            debitDetails: JSON? = nil,
            creditDetails: JSON? = nil
        ) {
            self.payments = payments
            self.purchases = purchases
            self.fees = fees
            self.debits = debits
            self.credits = credits
            self.interest = interest
            self.cashAdvances = cashAdvances
            self.balanceTransfers = balanceTransfers
            self.paymentDetails = paymentDetails
            self.debitDetails = debitDetails
            self.creditDetails = creditDetails
        }
    }
}
