public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TierScheduleResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.TierScheduleEntry]
        public var hasMore: Bool

        public init(data: [Lithic.TierScheduleEntry], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.FinancialAccountResponse]
        public var hasMore: Bool

        public init(data: [Lithic.FinancialAccountResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
