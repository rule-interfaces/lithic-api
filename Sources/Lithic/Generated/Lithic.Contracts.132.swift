public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct EventSubscription: Sendable {
        package let contract: LithicContracts.API
        package let eventSubscriptionToken: String
    }
}

extension Lithic.Path.V1 {
    public func eventSubscription(_ eventSubscriptionToken: String) -> Lithic.Path.V1.EventSubscription { .init(contract: contract, eventSubscriptionToken: eventSubscriptionToken) }
}

extension Lithic.Path.V1.EventSubscription {
    public func get() async throws(Lithic.Failure) -> Lithic.EventSubscription { try await self.contract.v1.eventSubscriptions.get(eventSubscriptionToken: self.eventSubscriptionToken) }

    public func update(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        disabled: Bool? = nil,
        eventTypes: [LithicContracts1.V1.EventSubscriptions.Request.Update.EventTypes]? = nil
    ) async throws(Lithic.Failure) -> Lithic.EventSubscription {
        try await self.contract.v1.eventSubscriptions.update(
            eventSubscriptionToken: self.eventSubscriptionToken,
            LithicContracts1.V1.EventSubscriptions.Request.Update(url: url, description: description, disabled: disabled, eventTypes: eventTypes)
        )
    }

    public func delete() async throws(Lithic.Failure) { try await self.contract.v1.eventSubscriptions.delete(eventSubscriptionToken: self.eventSubscriptionToken) }

    public func recover(_ query: LithicContracts1.V1.EventSubscriptions.Request.RecoverQuery, _ request: JSON) async throws(Lithic.Failure) {
        try await self.contract.v1.eventSubscriptions.recover(eventSubscriptionToken: self.eventSubscriptionToken, query, request)
    }

    public func replayMissing(begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Lithic.Failure) {
        try await self.contract.v1.eventSubscriptions.replayMissing(
            eventSubscriptionToken: self.eventSubscriptionToken,
            LithicContracts1.V1.EventSubscriptions.Request.ReplayMissingQuery(begin: begin, end: end)
        )
    }
}
