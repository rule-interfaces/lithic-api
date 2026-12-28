public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct Return: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var `return`: Lithic.Path.V1.Simulate.Return { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.Return {
    public func create(
        amount: Int64,
        descriptor: String,
        pan: String,
        billingCurrency: String? = nil,
        settlementCurrency: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.Return.Reply.Create {
        try await self.contract.v1.simulate.`return`.create(
            LithicContracts2.V1.Simulate.Return.Request.Create(amount: amount, descriptor: descriptor, pan: pan, billingCurrency: billingCurrency, settlementCurrency: settlementCurrency)
        )
    }
}
