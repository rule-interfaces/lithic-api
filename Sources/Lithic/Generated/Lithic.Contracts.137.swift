public import Lithic_Types

extension Lithic.Path.V1.Event {
    public struct EventSubscriptions: Sendable {
        package let contract: LithicContracts.API
        package let eventToken: String
    }
}

extension Lithic.Path.V1.Event {
    public var eventSubscriptions: Lithic.Path.V1.Event.EventSubscriptions { .init(contract: contract, eventToken: eventToken) }
}
