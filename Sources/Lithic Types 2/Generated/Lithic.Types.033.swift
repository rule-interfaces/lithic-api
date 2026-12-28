public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoanTapesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.LoanTapeResponse]
        public var hasMore: Bool

        public init(data: [Lithic.LoanTapeResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
