public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct DigitalCardArt: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var digitalCardArt: Lithic.Path.V1.DigitalCardArt { .init(contract: contract) }
}

extension Lithic.Path.V1.DigitalCardArt {
    public func list(endingBefore: String? = nil, pageSize: Int64? = nil, startingAfter: String? = nil) async throws(Lithic.Failure) -> LithicContracts1.V1.DigitalCardArt.Reply.List {
        try await self.contract.v1.digitalCardArt.list(LithicContracts1.V1.DigitalCardArt.Request.ListQuery(endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter))
    }
}
