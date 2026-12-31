public import Coder
public import Form
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1.Cards {
    public struct WithPan: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Cards {
    public var withPan: Lithic.Path.V1.Cards.WithPan { .init(contract: contract) }
}

extension Lithic.Path.V1.Cards.WithPan {
    public func create(
        type: LithicContracts1.V1.Cards.WithPan.Request.Create.TypeValue,
        include: Lithic.Joined<String>? = nil,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        carrier: Lithic.Carrier? = nil,
        digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        expMonth: String? = nil,
        expYear: String? = nil,
        memo: String? = nil,
        pin: String? = nil,
        productId: String? = nil,
        replacementFor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        replacementSubstatus: LithicContracts1.V1.Cards.WithPan.Request.Create.ReplacementSubstatus? = nil,
        replacementComment: String? = nil,
        replacementAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        shippingAddress: Lithic.ShippingAddress? = nil,
        shippingMethod: LithicContracts1.V1.Cards.WithPan.Request.Create.ShippingMethod? = nil,
        spendLimit: Int64? = nil,
        spendLimitDuration: LithicContracts1.V1.Cards.WithPan.Request.Create.SpendLimitDuration? = nil,
        state: LithicContracts1.V1.Cards.WithPan.Request.Create.State? = nil,
        tags: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.withPan.create(
            LithicContracts1.V1.Cards.WithPan.Request.CreateQuery(include: include),
            LithicContracts1.V1.Cards.WithPan.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            LithicContracts1.V1.Cards.WithPan.Request.Create(
                type: type,
                accountToken: accountToken,
                cardProgramToken: cardProgramToken,
                bulkOrderToken: bulkOrderToken,
                carrier: carrier,
                digitalCardArtToken: digitalCardArtToken,
                expMonth: expMonth,
                expYear: expYear,
                memo: memo,
                pin: pin,
                productId: productId,
                replacementFor: replacementFor,
                replacementSubstatus: replacementSubstatus,
                replacementComment: replacementComment,
                replacementAccountToken: replacementAccountToken,
                shippingAddress: shippingAddress,
                shippingMethod: shippingMethod,
                spendLimit: spendLimit,
                spendLimitDuration: spendLimitDuration,
                state: state,
                tags: tags
            )
        )
    }
}
