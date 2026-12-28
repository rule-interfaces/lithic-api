public import Coder
public import IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V2 {
    public struct AuthRule: Sendable {
        package let contract: LithicContracts.API
        package let authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V2 {
    public func authRule(_ authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V2.AuthRule { .init(contract: contract, authRuleToken: authRuleToken) }
}

extension Lithic.Path.V2.AuthRule {
    public func get() async throws(Lithic.Failure) -> Lithic.AuthRule { try await self.contract.v2.authRules.get(authRuleToken: self.authRuleToken) }

    public func update(
        state: String? = nil,
        name: String? = nil,
        entities: Lithic.AuthRuleEntities? = nil,
        accountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        businessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        programLevel: Bool? = nil,
        excludedCardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludedAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludedBusinessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Lithic.Failure) -> Lithic.AuthRule {
        try await self.contract.v2.authRules.update(
            authRuleToken: self.authRuleToken,
            LithicContracts.API.V2.AuthRules.Request.Update(
                state: state,
                name: name,
                entities: entities,
                accountTokens: accountTokens,
                businessAccountTokens: businessAccountTokens,
                cardTokens: cardTokens,
                programLevel: programLevel,
                excludedCardTokens: excludedCardTokens,
                excludedAccountTokens: excludedAccountTokens,
                excludedBusinessAccountTokens: excludedBusinessAccountTokens
            )
        )
    }

    public func delete() async throws(Lithic.Failure) { try await self.contract.v2.authRules.delete(authRuleToken: self.authRuleToken) }

    public func draft(parameters: Lithic.AuthRuleParameters? = nil) async throws(Lithic.Failure) -> Lithic.AuthRule {
        try await self.contract.v2.authRules.draft(authRuleToken: self.authRuleToken, LithicContracts.API.V2.AuthRules.Request.Draft(parameters: parameters))
    }

    public func promote() async throws(Lithic.Failure) -> Lithic.AuthRule { try await self.contract.v2.authRules.promote(authRuleToken: self.authRuleToken) }
}
