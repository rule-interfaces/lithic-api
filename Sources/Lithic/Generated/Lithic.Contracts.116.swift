public import Coder
public import IETF_RFC_3986
public import IETF_RFC_4648
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Card: Sendable {
        package let contract: LithicContracts.API
        package let cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func card(_ cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Card { .init(contract: contract, cardToken: cardToken) }
}

extension Lithic.Path.V1.Card {
    public func get() async throws(Lithic.Failure) -> Lithic.PciCardResponse { try await self.contract.v1.cards.get(cardToken: self.cardToken) }

    public func update(
        digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        memo: String? = nil,
        networkProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pin: String? = nil,
        pinStatus: String? = nil,
        spendLimit: Int64? = nil,
        spendLimitDuration: LithicContracts1.V1.Cards.Request.Update.SpendLimitDuration? = nil,
        state: LithicContracts1.V1.Cards.Request.Update.State? = nil,
        tags: [String: String]? = nil,
        substatus: LithicContracts1.V1.Cards.Request.Update.Substatus? = nil,
        comment: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.update(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.Request.Update(
                digitalCardArtToken: digitalCardArtToken,
                memo: memo,
                networkProgramToken: networkProgramToken,
                pin: pin,
                pinStatus: pinStatus,
                spendLimit: spendLimit,
                spendLimitDuration: spendLimitDuration,
                state: state,
                tags: tags,
                substatus: substatus,
                comment: comment
            )
        )
    }

    public func provision(
        certificate: IETF.RFC.`4648`.Base64.Bytes? = nil,
        clientWalletAccountId: String? = nil,
        clientDeviceId: String? = nil,
        digitalWallet: LithicContracts1.V1.Cards.Request.Provision.DigitalWallet? = nil,
        nonce: IETF.RFC.`4648`.Base64.Bytes? = nil,
        nonceSignature: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Cards.Reply.Provision {
        try await self.contract.v1.cards.provision(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.Request.Provision(
                certificate: certificate,
                clientWalletAccountId: clientWalletAccountId,
                clientDeviceId: clientDeviceId,
                digitalWallet: digitalWallet,
                nonce: nonce,
                nonceSignature: nonceSignature
            )
        )
    }

    public func webProvision(
        digitalWallet: LithicContracts1.V1.Cards.Request.WebProvision.DigitalWallet? = nil,
        serverSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        clientDeviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        clientWalletAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> Lithic.WebPushProvisioningResponse {
        try await self.contract.v1.cards.webProvision(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.Request.WebProvision(digitalWallet: digitalWallet, serverSessionId: serverSessionId, clientDeviceId: clientDeviceId, clientWalletAccountId: clientWalletAccountId)
        )
    }

    public func reissue(
        carrier: Lithic.Carrier? = nil,
        productId: String? = nil,
        shippingAddress: Lithic.ShippingAddress? = nil,
        shippingMethod: LithicContracts1.V1.Cards.Request.Reissue.ShippingMethod? = nil
    ) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.reissue(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.Request.Reissue(carrier: carrier, productId: productId, shippingAddress: shippingAddress, shippingMethod: shippingMethod)
        )
    }

    public func renew(
        shippingAddress: Lithic.ShippingAddress,
        carrier: Lithic.Carrier? = nil,
        expMonth: String? = nil,
        expYear: String? = nil,
        productId: String? = nil,
        shippingMethod: LithicContracts1.V1.Cards.Request.Renew.ShippingMethod? = nil
    ) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.renew(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.Request.Renew(shippingAddress: shippingAddress, carrier: carrier, expMonth: expMonth, expYear: expYear, productId: productId, shippingMethod: shippingMethod)
        )
    }

    public func reassignAccount(newAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.reassignAccount(cardToken: self.cardToken, LithicContracts1.V1.Cards.Request.ReassignAccount(newAccountToken: newAccountToken))
    }

    public func convertPhysical(
        shippingAddress: Lithic.ShippingAddress,
        carrier: Lithic.Carrier? = nil,
        productId: String? = nil,
        shippingMethod: LithicContracts1.V1.Cards.Request.ConvertPhysical.ShippingMethod? = nil
    ) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.convertPhysical(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.Request.ConvertPhysical(shippingAddress: shippingAddress, carrier: carrier, productId: productId, shippingMethod: shippingMethod)
        )
    }

    public func embed(
        type: LithicContracts1.V1.Cards.Request.EmbedValue.TypeValue,
        targetOrigin: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        expiration: Int64? = nil,
        maxPinLength: Int64? = nil
    ) async throws(Lithic.Failure) -> Lithic.EmbedSessionResponse {
        try await self.contract.v1.cards.embedValue(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.Request.EmbedValue(type: type, targetOrigin: targetOrigin, expiration: expiration, maxPinLength: maxPinLength)
        )
    }

    public func tokenizations(agentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.Tokenization {
        try await self.contract.v1.cards.tokenizations(cardToken: self.cardToken, LithicContracts1.V1.Cards.Request.Tokenizations(agentToken: agentToken))
    }
}
