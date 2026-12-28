public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceDetails: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var remaining: Int64

        public init(amount: Int64, remaining: Int64) {
            self.amount = amount
            self.remaining = remaining
        }
    }
}
