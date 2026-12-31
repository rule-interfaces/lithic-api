public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount.Statement {
    public struct LineItems: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let statementToken: String
    }
}

extension Lithic.Path.V1.FinancialAccount.Statement {
    public var lineItems: Lithic.Path.V1.FinancialAccount.Statement.LineItems { .init(contract: contract, financialAccountToken: financialAccountToken, statementToken: statementToken) }
}

extension Lithic.Path.V1.FinancialAccount.Statement.LineItems {
    public func list(endingBefore: String? = nil, pageSize: Int64? = nil, startingAfter: String? = nil) async throws(Lithic.Failure) -> Lithic.StatementLineItemsResponse {
        try await self.contract.v1.financialAccounts.statements.lineItems.list(
            financialAccountToken: self.financialAccountToken,
            statementToken: self.statementToken,
            LithicContracts2.V1.FinancialAccounts.Statements.LineItems.Request.ListQuery(endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter)
        )
    }
}
