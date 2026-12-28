public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenToBuySummary: Hashable, Sendable, JSON.Coded {
        public var security: Int64
        public var totalOutstandingSpend: Int64
        public var settledFunds: Int64?

        public init(security: Int64, totalOutstandingSpend: Int64, settledFunds: Int64? = nil) {
            self.security = security
            self.totalOutstandingSpend = totalOutstandingSpend
            self.settledFunds = settledFunds
        }
    }
}
