public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryDetails: Hashable, Sendable, JSON.Coded {
        public var purchases: String
        public var cashAdvances: String
        public var balanceTransfers: String

        public init(purchases: String, cashAdvances: String, balanceTransfers: String) {
            self.purchases = purchases
            self.cashAdvances = cashAdvances
            self.balanceTransfers = balanceTransfers
        }
    }
}
