public import Coder
public import IETF_RFC_3339
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.Event {
    public struct Attempts: Sendable {
        package let contract: LithicContracts.API
        package let eventToken: String
    }
}

extension Lithic.Path.V1.Event {
    public var attempts: Lithic.Path.V1.Event.Attempts { .init(contract: contract, eventToken: eventToken) }
}

extension Lithic.Path.V1.Event.Attempts {
    public func list(
        status: LithicContracts1.V1.Events.Attempts.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Events.Attempts.Reply.List {
        try await self.contract.v1.events.attempts.list(
            eventToken: self.eventToken,
            LithicContracts1.V1.Events.Attempts.Request.ListQuery(status: status, begin: begin, end: end, endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter)
        )
    }
}
