public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.EventSubscription {
    public struct Secret: Sendable {
        package let contract: LithicContracts.API
        package let eventSubscriptionToken: String
    }
}

extension Lithic.Path.V1.EventSubscription {
    public var secret: Lithic.Path.V1.EventSubscription.Secret { .init(contract: contract, eventSubscriptionToken: eventSubscriptionToken) }
}

extension Lithic.Path.V1.EventSubscription.Secret {
    public func get() async throws(Lithic.Failure) -> LithicContracts1.V1.EventSubscriptions.Secret.Reply.Get {
        try await self.contract.v1.eventSubscriptions.secret.get(eventSubscriptionToken: self.eventSubscriptionToken)
    }
}
