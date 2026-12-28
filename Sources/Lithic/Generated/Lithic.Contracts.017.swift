public import Lithic_Contracts_1
public import Lithic_Types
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
        _ query: LithicContracts1.V1.Cards.WithPan.Request.CreateQuery,
        _ headers: LithicContracts1.V1.Cards.WithPan.Request.CreateHeaders,
        _ request: LithicContracts1.V1.Cards.WithPan.Request.Create
    ) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.withPan.create(query, headers, request)
    }
}
