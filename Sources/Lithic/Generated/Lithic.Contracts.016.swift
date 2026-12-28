public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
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

    public func create(_ headers: LithicContracts1.V1.Cards.Request.CreateHeaders, _ request: LithicContracts1.V1.Cards.Request.Create) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.create(headers, request)
    }
}
