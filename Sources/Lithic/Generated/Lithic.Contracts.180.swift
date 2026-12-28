public import Coder
public import IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V2.AuthRule {
    public struct Entities: Sendable {
        package let contract: LithicContracts.API
        package let authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V2.AuthRule {
    public var entities: Lithic.Path.V2.AuthRule.Entities { .init(contract: contract, authRuleToken: authRuleToken) }
}

extension Lithic.Path.V2.AuthRule.Entities {
    public func update(add: Lithic.AuthRuleEntities? = nil, remove: Lithic.AuthRuleEntities? = nil) async throws(Lithic.Failure) -> Lithic.AuthRule {
        try await self.contract.v2.authRules.entities.update(authRuleToken: self.authRuleToken, LithicContracts.API.V2.AuthRules.Entities.Request.Update(add: add, remove: remove))
    }
}
