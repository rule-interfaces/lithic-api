public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentAllocation: Hashable, Sendable, JSON.Coded {
        public var interest: Int64
        public var principal: Int64
        public var fees: Int64
        public var interestDetails: Lithic.CategoryDetails?
        public var principalDetails: Lithic.CategoryDetails?
        public var feeDetails: Lithic.CategoryDetails?

        public init(
            interest: Int64,
            principal: Int64,
            fees: Int64,
            interestDetails: Lithic.CategoryDetails? = nil,
            principalDetails: Lithic.CategoryDetails? = nil,
            feeDetails: Lithic.CategoryDetails? = nil
        ) {
            self.interest = interest
            self.principal = principal
            self.fees = fees
            self.interestDetails = interestDetails
            self.principalDetails = principalDetails
            self.feeDetails = feeDetails
        }
    }
}
