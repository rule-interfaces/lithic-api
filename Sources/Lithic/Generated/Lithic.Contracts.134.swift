import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.EventSubscription.Secret {
    public struct Rotate: Sendable {
        package let contract: LithicContracts.API
        package let eventSubscriptionToken: String
    }
}

extension Lithic.Path.V1.EventSubscription.Secret {
    public var rotate: Lithic.Path.V1.EventSubscription.Secret.Rotate { .init(contract: contract, eventSubscriptionToken: eventSubscriptionToken) }
}

extension Lithic.Path.V1.EventSubscription.Secret.Rotate {
    public func create() async throws(Lithic.Failure) { try await self.contract.v1.eventSubscriptions.secret.rotate.create(eventSubscriptionToken: self.eventSubscriptionToken) }
}
