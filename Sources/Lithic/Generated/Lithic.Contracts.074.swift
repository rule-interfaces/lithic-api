public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct EventSubscription: Sendable {
        package let contract: LithicContracts.API
        package let eventSubscriptionToken: String
    }
}

extension Lithic.Path.V1.Simulate {
    public func eventSubscription(_ eventSubscriptionToken: String) -> Lithic.Path.V1.Simulate.EventSubscription { .init(contract: contract, eventSubscriptionToken: eventSubscriptionToken) }
}

extension Lithic.Path.V1.Simulate.EventSubscription {
    public func sendExample(eventType: LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample.EventType? = nil) async throws(Lithic.Failure) {
        try await self.contract.v1.simulate.eventSubscriptions.sendExample(
            eventSubscriptionToken: self.eventSubscriptionToken,
            LithicContracts2.V1.Simulate.EventSubscriptions.Request.SendExample(eventType: eventType)
        )
    }
}
