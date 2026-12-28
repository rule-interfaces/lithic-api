public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Payment: Sendable {
        package let contract: LithicContracts.API
        package let paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func payment(_ paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Payment { .init(contract: contract, paymentToken: paymentToken) }
}

extension Lithic.Path.V1.Payment {
    public func get() async throws(Lithic.Failure) -> Lithic.PaymentTransaction { try await self.contract.v1.payments.get(paymentToken: self.paymentToken) }

    public func retry(method: LithicContracts2.V1.Payments.Request.Retry.Method? = nil) async throws(Lithic.Failure) -> Lithic.PostPaymentResponse {
        try await self.contract.v1.payments.retry(paymentToken: self.paymentToken, LithicContracts2.V1.Payments.Request.Retry(method: method))
    }

    public func `return`(
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        returnReasonCode: String,
        memo: String? = nil,
        addenda: String? = nil,
        dateOfDeath: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Lithic.Failure) -> Lithic.PaymentTransaction {
        try await self.contract.v1.payments.`return`(
            paymentToken: self.paymentToken,
            LithicContracts2.V1.Payments.Request.Return(financialAccountToken: financialAccountToken, returnReasonCode: returnReasonCode, memo: memo, addenda: addenda, dateOfDeath: dateOfDeath)
        )
    }
}
