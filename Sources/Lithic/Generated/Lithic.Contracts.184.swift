public import Coder
public import IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V2.AuthRule {
    public struct Backtest: Sendable {
        package let contract: LithicContracts.API
        package let authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let authRuleBacktestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V2.AuthRule {
    public func backtest(_ authRuleBacktestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V2.AuthRule.Backtest {
        .init(contract: contract, authRuleToken: authRuleToken, authRuleBacktestToken: authRuleBacktestToken)
    }
}

extension Lithic.Path.V2.AuthRule.Backtest {
    public func get() async throws(Lithic.Failure) -> Lithic.BacktestResults {
        try await self.contract.v2.authRules.backtests.get(authRuleToken: self.authRuleToken, authRuleBacktestToken: self.authRuleBacktestToken)
    }
}
