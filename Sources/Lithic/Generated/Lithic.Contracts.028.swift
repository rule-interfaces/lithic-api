import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.Embed {
    public struct Card: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Embed {
    public var card: Lithic.Path.V1.Embed.Card { .init(contract: contract) }
}

extension Lithic.Path.V1.Embed.Card {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(embedRequest: String, hmac: String) async throws(Lithic.Failure) -> String {
        try await self.contract.v1.embedValue.card.get(LithicContracts1.V1.EmbedValue.Card.Request.GetQuery(embedRequest: embedRequest, hmac: hmac))
    }
}
