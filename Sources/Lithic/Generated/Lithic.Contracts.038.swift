public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Events: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var events: Lithic.Path.V1.Events { .init(contract: contract) }
}

extension Lithic.Path.V1.Events {
    public func list(
        eventTypes: Lithic.Joined<LithicContracts1.V1.Events.Request.ListQuery.EventTypes>? = nil,
        withContent: Bool? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Events.Reply.List {
        try await self.contract.v1.events.list(
            LithicContracts1.V1.Events.Request.ListQuery(
                eventTypes: eventTypes,
                withContent: withContent,
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }
}
