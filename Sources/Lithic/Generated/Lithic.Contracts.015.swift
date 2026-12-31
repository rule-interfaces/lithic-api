public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Cards: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var cards: Lithic.Path.V1.Cards { .init(contract: contract) }
}

extension Lithic.Path.V1.Cards {
    public func list(
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        state: LithicContracts1.V1.Cards.Request.ListQuery.State? = nil,
        memo: String? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Cards.Reply.List {
        try await self.contract.v1.cards.list(
            LithicContracts1.V1.Cards.Request.ListQuery(
                accountToken: accountToken,
                state: state,
                memo: memo,
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        type: LithicContracts1.V1.Cards.Request.Create.TypeValue,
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
        replacementSubstatus: LithicContracts1.V1.Cards.Request.Create.ReplacementSubstatus? = nil,
        replacementComment: String? = nil,
        replacementAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        shippingAddress: Lithic.ShippingAddress? = nil,
        shippingMethod: LithicContracts1.V1.Cards.Request.Create.ShippingMethod? = nil,
        spendLimit: Int64? = nil,
        spendLimitDuration: LithicContracts1.V1.Cards.Request.Create.SpendLimitDuration? = nil,
        state: LithicContracts1.V1.Cards.Request.Create.State? = nil,
        tags: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.create(
            LithicContracts1.V1.Cards.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            LithicContracts1.V1.Cards.Request.Create(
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
