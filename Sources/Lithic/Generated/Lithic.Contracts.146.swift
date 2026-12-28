public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.FinancialAccount {
    public struct Balances: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var balances: Lithic.Path.V1.FinancialAccount.Balances { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.Balances {
    public func list(
        balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.FinancialAccounts.Balances.Reply.List {
        try await self.contract.v1.financialAccounts.balances.list(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.Balances.Request.ListQuery(balanceDate: balanceDate, lastTransactionEventToken: lastTransactionEventToken)
        )
    }
}
