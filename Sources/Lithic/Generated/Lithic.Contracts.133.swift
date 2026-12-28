public import Coder
public import IETF_RFC_3339
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.EventSubscription {
    public struct Attempts: Sendable {
        package let contract: LithicContracts.API
        package let eventSubscriptionToken: String
    }
}

extension Lithic.Path.V1.EventSubscription {
    public var attempts: Lithic.Path.V1.EventSubscription.Attempts { .init(contract: contract, eventSubscriptionToken: eventSubscriptionToken) }
}

extension Lithic.Path.V1.EventSubscription.Attempts {
    public func list(
        status: LithicContracts1.V1.EventSubscriptions.Attempts.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.EventSubscriptions.Attempts.Reply.List {
        try await self.contract.v1.eventSubscriptions.attempts.list(
            eventSubscriptionToken: self.eventSubscriptionToken,
            LithicContracts1.V1.EventSubscriptions.Attempts.Request.ListQuery(status: status, begin: begin, end: end, endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter)
        )
    }
}
