public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct Authorize: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var authorize: Lithic.Path.V1.Simulate.Authorize { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.Authorize {
    public func create(
        amount: Int64,
        descriptor: String,
        pan: String,
        billingCurrency: String? = nil,
        mcc: String? = nil,
        merchantAcceptorId: String? = nil,
        merchantAcceptorCity: String? = nil,
        merchantAcceptorState: String? = nil,
        merchantAcceptorCountry: String? = nil,
        merchantAmount: Int64? = nil,
        merchantCurrency: String? = nil,
        partialApprovalCapable: Bool? = nil,
        pin: String? = nil,
        settlementCurrency: String? = nil,
        status: LithicContracts2.V1.Simulate.Authorize.Request.Create.Status? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.Authorize.Reply.Create {
        try await self.contract.v1.simulate.authorize.create(
            LithicContracts2.V1.Simulate.Authorize.Request.Create(
                amount: amount,
                descriptor: descriptor,
                pan: pan,
                billingCurrency: billingCurrency,
                mcc: mcc,
                merchantAcceptorId: merchantAcceptorId,
                merchantAcceptorCity: merchantAcceptorCity,
                merchantAcceptorState: merchantAcceptorState,
                merchantAcceptorCountry: merchantAcceptorCountry,
                merchantAmount: merchantAmount,
                merchantCurrency: merchantCurrency,
                partialApprovalCapable: partialApprovalCapable,
                pin: pin,
                settlementCurrency: settlementCurrency,
                status: status
            )
        )
    }
}
