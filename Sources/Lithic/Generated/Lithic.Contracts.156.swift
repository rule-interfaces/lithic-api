public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct Statement: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let statementToken: String
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public func statement(_ statementToken: String) -> Lithic.Path.V1.FinancialAccount.Statement {
        .init(contract: contract, financialAccountToken: financialAccountToken, statementToken: statementToken)
    }
}

extension Lithic.Path.V1.FinancialAccount.Statement {
    public func get() async throws(Lithic.Failure) -> Lithic.StatementResponse {
        try await self.contract.v1.financialAccounts.statements.get(financialAccountToken: self.financialAccountToken, statementToken: self.statementToken)
    }
}
