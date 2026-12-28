public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectionalLimits: Hashable, Sendable, JSON.Coded {
        public var credit: Lithic.LimitWithProgress
        public var debit: Lithic.LimitWithProgress

        public init(credit: Lithic.LimitWithProgress, debit: Lithic.LimitWithProgress) {
            self.credit = credit
            self.debit = debit
        }
    }
}
