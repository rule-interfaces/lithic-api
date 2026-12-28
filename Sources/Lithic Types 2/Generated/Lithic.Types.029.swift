public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HoldsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.HoldTransaction]
        public var hasMore: Bool

        public init(data: [Lithic.HoldTransaction], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
