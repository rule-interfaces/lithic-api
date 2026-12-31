public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct EventSubscriptions: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var eventSubscriptions: Lithic.Path.V1.Simulate.EventSubscriptions { .init(contract: contract) }
}
