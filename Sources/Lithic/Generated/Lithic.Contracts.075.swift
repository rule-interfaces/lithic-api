public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Simulate {
    public struct Payment: Sendable {
        package let contract: LithicContracts.API
        package let paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Simulate {
    public func payment(_ paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Simulate.Payment { .init(contract: contract, paymentToken: paymentToken) }
}

extension Lithic.Path.V1.Simulate.Payment {
    public func action(
        eventType: LithicContracts2.V1.Simulate.Payments.Request.Action.EventType,
        returnReasonCode: String? = nil,
        declineReason: LithicContracts2.V1.Simulate.Payments.Request.Action.DeclineReason? = nil,
        returnAddenda: String? = nil,
        dateOfDeath: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Lithic.Failure) -> Lithic.SimulatePaymentResponse {
        try await self.contract.v1.simulate.payments.action(
            paymentToken: self.paymentToken,
            LithicContracts2.V1.Simulate.Payments.Request.Action(
                eventType: eventType,
                returnReasonCode: returnReasonCode,
                declineReason: declineReason,
                returnAddenda: returnAddenda,
                dateOfDeath: dateOfDeath
            )
        )
    }
}
