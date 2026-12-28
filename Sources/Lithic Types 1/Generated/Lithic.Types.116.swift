public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LimitWithProgress: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var amountOriginated: Int64?

        public init(limit: Int64, amountOriginated: Int64? = nil) {
            self.limit = limit
            self.amountOriginated = amountOriginated
        }
    }
}
