public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionCategoryBalances: Hashable, Sendable, JSON.Coded {
        public var purchases: Lithic.CategoryBalances
        public var cashAdvances: Lithic.CategoryBalances
        public var balanceTransfers: Lithic.CategoryBalances

        public init(purchases: Lithic.CategoryBalances, cashAdvances: Lithic.CategoryBalances, balanceTransfers: Lithic.CategoryBalances) {
            self.purchases = purchases
            self.cashAdvances = cashAdvances
            self.balanceTransfers = balanceTransfers
        }
    }
}
