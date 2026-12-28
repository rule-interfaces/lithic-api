public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_3
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct ExternalPayment: Sendable {
        package let contract: LithicContracts.API
        package let externalPaymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func externalPayment(_ externalPaymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.ExternalPayment {
        .init(contract: contract, externalPaymentToken: externalPaymentToken)
    }
}

extension Lithic.Path.V1.ExternalPayment {
    public func get() async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse { try await self.contract.v1.externalPayments.get(externalPaymentToken: self.externalPaymentToken) }

    public func settle(
        effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        memo: String? = nil,
        progressTo: LithicContracts3.V1.ExternalPayments.Request.Settle.ProgressTo? = nil
    ) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse {
        try await self.contract.v1.externalPayments.settle(
            externalPaymentToken: self.externalPaymentToken,
            LithicContracts3.V1.ExternalPayments.Request.Settle(effectiveDate: effectiveDate, memo: memo, progressTo: progressTo)
        )
    }

    public func release(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, memo: String? = nil) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse {
        try await self.contract.v1.externalPayments.release(
            externalPaymentToken: self.externalPaymentToken,
            LithicContracts3.V1.ExternalPayments.Request.Release(effectiveDate: effectiveDate, memo: memo)
        )
    }

    public func cancel(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, memo: String? = nil) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse {
        try await self.contract.v1.externalPayments.cancel(
            externalPaymentToken: self.externalPaymentToken,
            LithicContracts3.V1.ExternalPayments.Request.Cancel(effectiveDate: effectiveDate, memo: memo)
        )
    }

    public func reverse(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, memo: String? = nil) async throws(Lithic.Failure) -> Lithic.ExternalPaymentResponse {
        try await self.contract.v1.externalPayments.reverse(
            externalPaymentToken: self.externalPaymentToken,
            LithicContracts3.V1.ExternalPayments.Request.Reverse(effectiveDate: effectiveDate, memo: memo)
        )
    }
}
