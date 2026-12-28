import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Cards {
    public struct SearchByPan: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Cards {
    public var searchByPan: Lithic.Path.V1.Cards.SearchByPan { .init(contract: contract) }
}

extension Lithic.Path.V1.Cards.SearchByPan {
    public func create(pan: String) async throws(Lithic.Failure) -> Lithic.PciCardResponse {
        try await self.contract.v1.cards.searchByPan.create(LithicContracts1.V1.Cards.SearchByPan.Request.Create(pan: pan))
    }
}
