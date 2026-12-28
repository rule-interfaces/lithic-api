public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTransactionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.CardTransaction]?
        public var hasMore: Bool?

        public init(data: [Lithic.CardTransaction]? = nil, hasMore: Bool? = nil) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
