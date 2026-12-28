public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct CreditAuthorizationAdvice: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var creditAuthorizationAdvice: Lithic.Path.V1.Simulate.CreditAuthorizationAdvice { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.CreditAuthorizationAdvice {
    public func create(
        amount: Int64,
        descriptor: String,
        pan: String,
        billingCurrency: String? = nil,
        mcc: String? = nil,
        merchantAcceptorId: String? = nil,
        merchantAcceptorCity: String? = nil,
        merchantAcceptorState: String? = nil,
        merchantAcceptorCountry: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Reply.Create {
        try await self.contract.v1.simulate.creditAuthorizationAdvice.create(
            LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Request.Create(
                amount: amount,
                descriptor: descriptor,
                pan: pan,
                billingCurrency: billingCurrency,
                mcc: mcc,
                merchantAcceptorId: merchantAcceptorId,
                merchantAcceptorCity: merchantAcceptorCity,
                merchantAcceptorState: merchantAcceptorState,
                merchantAcceptorCountry: merchantAcceptorCountry
            )
        )
    }
}
