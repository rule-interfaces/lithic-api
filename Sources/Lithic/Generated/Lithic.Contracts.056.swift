public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct IpRanges: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var ipRanges: Lithic.Path.V1.IpRanges { .init(contract: contract) }
}

extension Lithic.Path.V1.IpRanges {
    public func get() async throws(Lithic.Failure) -> LithicContracts2.V1.IpRanges.Reply.Get { try await self.contract.v1.ipRanges.get() }
}
