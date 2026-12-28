public import Coder
public import IETF_RFC_3986
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct EventSubscriptions: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var eventSubscriptions: Lithic.Path.V1.EventSubscriptions { .init(contract: contract) }
}

extension Lithic.Path.V1.EventSubscriptions {
    public func list(endingBefore: String? = nil, pageSize: Int64? = nil, startingAfter: String? = nil) async throws(Lithic.Failure) -> LithicContracts1.V1.EventSubscriptions.Reply.List {
        try await self.contract.v1.eventSubscriptions.list(LithicContracts1.V1.EventSubscriptions.Request.ListQuery(endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter))
    }

    public func create(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        disabled: Bool? = nil,
        eventTypes: [LithicContracts1.V1.EventSubscriptions.Request.Create.EventTypes]? = nil
    ) async throws(Lithic.Failure) -> Lithic.EventSubscription {
        try await self.contract.v1.eventSubscriptions.create(LithicContracts1.V1.EventSubscriptions.Request.Create(url: url, description: description, disabled: disabled, eventTypes: eventTypes))
    }
}
