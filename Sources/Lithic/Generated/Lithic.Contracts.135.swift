import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct Event: Sendable {
        package let contract: LithicContracts.API
        package let eventToken: String
    }
}

extension Lithic.Path.V1 {
    public func event(_ eventToken: String) -> Lithic.Path.V1.Event { .init(contract: contract, eventToken: eventToken) }
}

extension Lithic.Path.V1.Event {
    public func get() async throws(Lithic.Failure) -> Lithic.Event { try await self.contract.v1.events.get(eventToken: self.eventToken) }
}
