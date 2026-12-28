public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.ThreeDsAuthentication {
    public struct Simulate: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.ThreeDsAuthentication {
    public var simulate: Lithic.Path.V1.ThreeDsAuthentication.Simulate { .init(contract: contract) }
}

extension Lithic.Path.V1.ThreeDsAuthentication.Simulate {
    public func create(
        merchant: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Merchant,
        pan: String,
        transaction: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Transaction,
        cardExpiryCheck: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.CardExpiryCheck? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.ThreeDsAuthentication.Simulate.Reply.Create {
        try await self.contract.v1.threeDsAuthentication.simulate.create(
            LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create(merchant: merchant, pan: pan, transaction: transaction, cardExpiryCheck: cardExpiryCheck)
        )
    }
}
