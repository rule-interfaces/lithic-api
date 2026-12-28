public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.Dispute]
        public var hasMore: Bool

        public init(data: [Lithic.Dispute], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
