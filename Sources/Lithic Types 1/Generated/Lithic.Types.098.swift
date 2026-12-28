public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryBalances: Hashable, Sendable, JSON.Coded {
        public var interest: Int64
        public var principal: Int64
        public var fees: Int64

        public init(interest: Int64, principal: Int64, fees: Int64) {
            self.interest = interest
            self.principal = principal
            self.fees = fees
        }
    }
}
