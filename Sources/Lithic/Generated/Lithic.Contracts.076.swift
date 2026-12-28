public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Status: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var status: Lithic.Path.V1.Status { .init(contract: contract) }
}

extension Lithic.Path.V1.Status {
    public func get() async throws(Lithic.Failure) -> LithicContracts2.V1.Status.Reply.Get { try await self.contract.v1.status.get() }
}
