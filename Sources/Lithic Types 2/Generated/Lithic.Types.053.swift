public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferLimitsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.TransferLimitItem]
        public var hasMore: Bool

        public init(data: [Lithic.TransferLimitItem], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
