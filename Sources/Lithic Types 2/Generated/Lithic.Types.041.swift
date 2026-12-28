public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseTransactionsResponse: Hashable, Sendable, JSON.Coded {
        public var hasMore: Bool
        public var data: [Lithic.BaseTransactionResponse]

        public init(hasMore: Bool, data: [Lithic.BaseTransactionResponse]) {
            self.hasMore = hasMore
            self.data = data
        }
    }
}
