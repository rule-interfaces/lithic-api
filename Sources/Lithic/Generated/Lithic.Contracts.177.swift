public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Types

extension Lithic.Path.V2.AuthRules {
    public struct Results: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V2.AuthRules {
    public var results: Lithic.Path.V2.AuthRules.Results { .init(contract: contract) }
}

extension Lithic.Path.V2.AuthRules.Results {
    public func list(
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil,
        startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        hasActions: Bool? = nil
    ) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Results.Reply.List {
        try await self.contract.v2.authRules.results.list(
            LithicContracts.API.V2.AuthRules.Results.Request.ListQuery(
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter,
                eventToken: eventToken,
                authRuleToken: authRuleToken,
                begin: begin,
                end: end,
                hasActions: hasActions
            )
        )
    }
}
