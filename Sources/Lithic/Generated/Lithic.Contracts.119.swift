public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.Card {
    public struct Balances: Sendable {
        package let contract: LithicContracts.API
        package let cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Card {
    public var balances: Lithic.Path.V1.Card.Balances { .init(contract: contract, cardToken: cardToken) }
}

extension Lithic.Path.V1.Card.Balances {
    public func list(
        balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Cards.Balances.Reply.List {
        try await self.contract.v1.cards.balances.list(
            cardToken: self.cardToken,
            LithicContracts1.V1.Cards.Balances.Request.ListQuery(balanceDate: balanceDate, lastTransactionEventToken: lastTransactionEventToken)
        )
    }
}
