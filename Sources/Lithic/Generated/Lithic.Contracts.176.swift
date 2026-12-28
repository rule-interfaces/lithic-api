public import Coder
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V2 {
    public struct AuthRules: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V2 {
    public var authRules: Lithic.Path.V2.AuthRules { .init(contract: contract) }
}

extension Lithic.Path.V2.AuthRules {
    public func list(
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil,
        startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cardTags: [String: String]? = nil,
        scope: LithicContracts.API.V2.AuthRules.Request.ListQuery.Scope? = nil,
        eventStream: LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStream? = nil,
        eventStreams: Lithic.Joined<LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStreams>? = nil
    ) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Reply.List {
        try await self.contract.v2.authRules.list(
            LithicContracts.API.V2.AuthRules.Request.ListQuery(
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter,
                cardToken: cardToken,
                accountToken: accountToken,
                businessAccountToken: businessAccountToken,
                cardTags: cardTags,
                scope: scope,
                eventStream: eventStream,
                eventStreams: eventStreams
            )
        )
    }

    public func create(_ request: Lithic.CreateAuthRuleRequest) async throws(Lithic.Failure) -> Lithic.AuthRule { try await self.contract.v2.authRules.create(request) }
}
