public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Simulate.AccountHolders {
    public struct EnrollmentDocumentReview: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate.AccountHolders {
    public var enrollmentDocumentReview: Lithic.Path.V1.Simulate.AccountHolders.EnrollmentDocumentReview { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.AccountHolders.EnrollmentDocumentReview {
    public func create(
        documentUploadToken: String,
        status: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.Status,
        statusReason: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.StatusReason? = nil,
        acceptedEntityStatusReasons: [String]? = nil
    ) async throws(Lithic.Failure) -> Lithic.Document {
        try await self.contract.v1.simulate.accountHolders.enrollmentDocumentReview.create(
            LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create(
                documentUploadToken: documentUploadToken,
                status: status,
                statusReason: statusReason,
                acceptedEntityStatusReasons: acceptedEntityStatusReasons
            )
        )
    }
}
