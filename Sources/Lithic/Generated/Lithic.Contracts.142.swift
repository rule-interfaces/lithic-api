import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.CreditProduct {
    public struct ExtendedCredit: Sendable {
        package let contract: LithicContracts.API
        package let creditProductToken: String
    }
}

extension Lithic.Path.V1.CreditProduct {
    public var extendedCredit: Lithic.Path.V1.CreditProduct.ExtendedCredit { .init(contract: contract, creditProductToken: creditProductToken) }
}

extension Lithic.Path.V1.CreditProduct.ExtendedCredit {
    public func get() async throws(Lithic.Failure) -> Lithic.ExtendedCredit { try await self.contract.v1.creditProducts.extendedCredit.get(creditProductToken: self.creditProductToken) }
}
