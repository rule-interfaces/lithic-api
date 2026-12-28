public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.FinancialAccount {
    public struct FinancialTransactions: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var financialTransactions: Lithic.Path.V1.FinancialAccount.FinancialTransactions { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.FinancialTransactions {
    public func list(
        category: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Category? = nil,
        result: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Result? = nil,
        status: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Reply.List {
        try await self.contract.v1.financialAccounts.financialTransactions.list(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery(
                category: category,
                result: result,
                status: status,
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }
}
