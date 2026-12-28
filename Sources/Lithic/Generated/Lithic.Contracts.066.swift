public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Simulate.Payments {
    public struct Return: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate.Payments {
    public var `return`: Lithic.Path.V1.Simulate.Payments.Return { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.Payments.Return {
    public func create(paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, returnReasonCode: String? = nil) async throws(Lithic.Failure) -> Lithic.SimulatePaymentResponse {
        try await self.contract.v1.simulate.payments.`return`.create(LithicContracts2.V1.Simulate.Payments.Return.Request.Create(paymentToken: paymentToken, returnReasonCode: returnReasonCode))
    }
}
