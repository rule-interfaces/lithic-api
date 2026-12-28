public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts2.V1.Simulate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountHolders: AccountHolders.Interface, Sendable {
        public protocol Interface {
            var enrollmentReview: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview { get }
            var enrollmentDocumentReview: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview { get }
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders: HTTP.Interface {}
