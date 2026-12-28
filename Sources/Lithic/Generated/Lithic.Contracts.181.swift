public import Coder
public import IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V2.AuthRule {
    public struct Features: Sendable {
        package let contract: LithicContracts.API
        package let authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V2.AuthRule {
    public var features: Lithic.Path.V2.AuthRule.Features { .init(contract: contract, authRuleToken: authRuleToken) }
}

extension Lithic.Path.V2.AuthRule.Features {
    public func get(
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> Lithic.AuthRuleFeatureState {
        try await self.contract.v2.authRules.features.get(
            authRuleToken: self.authRuleToken,
            LithicContracts.API.V2.AuthRules.Features.Request.GetQuery(accountToken: accountToken, cardToken: cardToken)
        )
    }
}
