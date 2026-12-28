public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Types

extension Lithic.Path.V2.AuthRule {
    public struct Backtests: Sendable {
        package let contract: LithicContracts.API
        package let authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V2.AuthRule {
    public var backtests: Lithic.Path.V2.AuthRule.Backtests { .init(contract: contract, authRuleToken: authRuleToken) }
}

extension Lithic.Path.V2.AuthRule.Backtests {
    public func list(
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil,
        startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Backtests.Reply.List {
        try await self.contract.v2.authRules.backtests.list(
            authRuleToken: self.authRuleToken,
            LithicContracts.API.V2.AuthRules.Backtests.Request.ListQuery(endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter)
        )
    }

    public func create(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Backtests.Reply.Create {
        try await self.contract.v2.authRules.backtests.create(authRuleToken: self.authRuleToken, LithicContracts.API.V2.AuthRules.Backtests.Request.Create(start: start, end: end))
    }
}
