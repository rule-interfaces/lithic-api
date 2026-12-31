public import JSON
import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.Event {
    public struct EventSubscription: Sendable {
        package let contract: LithicContracts.API
        package let eventToken: String
        package let eventSubscriptionToken: String
    }
}

extension Lithic.Path.V1.Event {
    public func eventSubscription(_ eventSubscriptionToken: String) -> Lithic.Path.V1.Event.EventSubscription {
        .init(contract: contract, eventToken: eventToken, eventSubscriptionToken: eventSubscriptionToken)
    }
}

extension Lithic.Path.V1.Event.EventSubscription {
    public func resend(_ request: JSON) async throws(Lithic.Failure) {
        try await self.contract.v1.events.eventSubscriptions.resend(eventToken: self.eventToken, eventSubscriptionToken: self.eventSubscriptionToken, request)
    }
}
