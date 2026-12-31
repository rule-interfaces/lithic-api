public import Coder
public import Form
import Form_IETF_RFC_4122
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Card {
    public struct WithPan: Sendable {
        package let contract: LithicContracts.API
        package let cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Card {
    public var withPan: Lithic.Path.V1.Card.WithPan { .init(contract: contract, cardToken: cardToken) }
}

extension Lithic.Path.V1.Card.WithPan {
    public func get(include: Lithic.Joined<String>? = nil) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.withPan.get(cardToken: self.cardToken, LithicContracts1.V1.Cards.WithPan.Request.GetQuery(include: include))
    }
}
