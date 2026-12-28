public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountsApiResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.BankAccountApiResponse]
        public var hasMore: Bool

        public init(data: [Lithic.BankAccountApiResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
