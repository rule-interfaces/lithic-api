public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementLineItemsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.StatementLineItemResponse]
        public var hasMore: Bool

        public init(data: [Lithic.StatementLineItemResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.StatementResponse]
        public var hasMore: Bool

        public init(data: [Lithic.StatementResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
