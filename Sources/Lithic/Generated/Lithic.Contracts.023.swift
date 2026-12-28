public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct CardPrograms: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var cardPrograms: Lithic.Path.V1.CardPrograms { .init(contract: contract) }
}

extension Lithic.Path.V1.CardPrograms {
    public func list(endingBefore: String? = nil, pageSize: Int64? = nil, startingAfter: String? = nil) async throws(Lithic.Failure) -> LithicContracts1.V1.CardPrograms.Reply.List {
        try await self.contract.v1.cardPrograms.list(LithicContracts1.V1.CardPrograms.Request.ListQuery(endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter))
    }
}
