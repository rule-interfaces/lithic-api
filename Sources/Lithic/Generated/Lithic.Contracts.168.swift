public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Tokenization: Sendable {
        package let contract: LithicContracts.API
        package let tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func tokenization(_ tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Tokenization { .init(contract: contract, tokenizationToken: tokenizationToken) }
}

extension Lithic.Path.V1.Tokenization {
    public func selectTfaMethod(method: LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod.Method) async throws(Lithic.Failure) -> Lithic.SelectTfaMethodResponse {
        try await self.contract.v1.tokenizations.selectTfaMethod(tokenizationToken: self.tokenizationToken, LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod(method: method))
    }

    public func submitTfa(value: String) async throws(Lithic.Failure) -> Lithic.SubmitTfaResponse {
        try await self.contract.v1.tokenizations.submitTfa(tokenizationToken: self.tokenizationToken, LithicContracts2.V1.Tokenizations.Request.SubmitTfa(value: value))
    }

    public func paymentCredentials(
        type: LithicContracts2.V1.Tokenizations.Request.PaymentCredentials.TypeValue,
        mandate: Lithic.PaymentCredentialsMandate,
        device: Lithic.PaymentCredentialsDevice
    ) async throws(Lithic.Failure) -> Lithic.CreatePaymentCredentialsResponse {
        try await self.contract.v1.tokenizations.paymentCredentials(
            tokenizationToken: self.tokenizationToken,
            LithicContracts2.V1.Tokenizations.Request.PaymentCredentials(type: type, mandate: mandate, device: device)
        )
    }

    public func get() async throws(Lithic.Failure) -> Lithic.Tokenization { try await self.contract.v1.tokenizations.get(tokenizationToken: self.tokenizationToken) }

    public func pause() async throws(Lithic.Failure) { try await self.contract.v1.tokenizations.pause(tokenizationToken: self.tokenizationToken) }

    public func unpause() async throws(Lithic.Failure) { try await self.contract.v1.tokenizations.unpause(tokenizationToken: self.tokenizationToken) }

    public func deactivate() async throws(Lithic.Failure) { try await self.contract.v1.tokenizations.deactivate(tokenizationToken: self.tokenizationToken) }

    public func activate() async throws(Lithic.Failure) { try await self.contract.v1.tokenizations.activate(tokenizationToken: self.tokenizationToken) }

    public func resendActivationCode(activationMethodType: LithicContracts2.V1.Tokenizations.Request.ResendActivationCode.ActivationMethodType? = nil) async throws(Lithic.Failure) {
        try await self.contract.v1.tokenizations.resendActivationCode(
            tokenizationToken: self.tokenizationToken,
            LithicContracts2.V1.Tokenizations.Request.ResendActivationCode(activationMethodType: activationMethodType)
        )
    }

    public func updateDigitalCardArt(digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Lithic.Failure) -> Lithic.Tokenization {
        try await self.contract.v1.tokenizations.updateDigitalCardArt(
            tokenizationToken: self.tokenizationToken,
            LithicContracts2.V1.Tokenizations.Request.UpdateDigitalCardArt(digitalCardArtToken: digitalCardArtToken)
        )
    }
}
