public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Simulate.AccountHolders {
    public struct EnrollmentReview: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate.AccountHolders {
    public var enrollmentReview: Lithic.Path.V1.Simulate.AccountHolders.EnrollmentReview { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.AccountHolders.EnrollmentReview {
    public func create(
        accountHolderToken: String? = nil,
        status: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.Status? = nil,
        statusReasons: [LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.StatusReasons]? = nil
    ) async throws(Lithic.Failure) -> Lithic.AccountHolderResponse {
        try await self.contract.v1.simulate.accountHolders.enrollmentReview.create(
            LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create(accountHolderToken: accountHolderToken, status: status, statusReasons: statusReasons)
        )
    }
}
