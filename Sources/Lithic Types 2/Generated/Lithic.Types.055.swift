public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalPaymentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.ExternalPaymentResponse]
        public var hasMore: Bool

        public init(data: [Lithic.ExternalPaymentResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
