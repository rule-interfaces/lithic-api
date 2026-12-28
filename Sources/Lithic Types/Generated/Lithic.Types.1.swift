public import JSON
public import JSON_Macros
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallmentPlansResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.InstallmentPlanResponse]
        public var hasMore: Bool

        public init(data: [Lithic.InstallmentPlanResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
