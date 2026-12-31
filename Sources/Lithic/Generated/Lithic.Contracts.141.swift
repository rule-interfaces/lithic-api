public import Lithic_Types

extension Lithic.Path.V1 {
    public struct CreditProduct: Sendable {
        package let contract: LithicContracts.API
        package let creditProductToken: String
    }
}

extension Lithic.Path.V1 {
    public func creditProduct(_ creditProductToken: String) -> Lithic.Path.V1.CreditProduct { .init(contract: contract, creditProductToken: creditProductToken) }
}
