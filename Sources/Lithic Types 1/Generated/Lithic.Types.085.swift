public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiabilityAllocation: Hashable, Sendable, JSON.Coded {
        public var originalAmount: Int64
        public var recoveredAmount: Int64
        public var writtenOffAmount: Int64
        public var deniedAmount: Int64
        public var remainingAmount: Int64

        public init(originalAmount: Int64, recoveredAmount: Int64, writtenOffAmount: Int64, deniedAmount: Int64, remainingAmount: Int64) {
            self.originalAmount = originalAmount
            self.recoveredAmount = recoveredAmount
            self.writtenOffAmount = writtenOffAmount
            self.deniedAmount = deniedAmount
            self.remainingAmount = remainingAmount
        }
    }
}
