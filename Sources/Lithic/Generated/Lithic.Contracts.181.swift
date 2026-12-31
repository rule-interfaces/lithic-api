public import Coder
public import IETF_RFC_9562
public import Lithic_Types

extension Lithic.Path.V2.AuthRule {
    public struct Versions: Sendable {
        package let contract: LithicContracts.API
        package let authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V2.AuthRule {
    public var versions: Lithic.Path.V2.AuthRule.Versions { .init(contract: contract, authRuleToken: authRuleToken) }
}

extension Lithic.Path.V2.AuthRule.Versions {
    public func get() async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Versions.Reply.Get { try await self.contract.v2.authRules.versions.get(authRuleToken: self.authRuleToken) }
}
