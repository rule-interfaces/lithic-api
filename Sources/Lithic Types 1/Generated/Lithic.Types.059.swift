public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountDue: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var pastDue: Int64

        public init(amount: Int64, pastDue: Int64) {
            self.amount = amount
            self.pastDue = pastDue
        }
    }
}
