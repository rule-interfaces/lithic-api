public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount.InstallmentPlan {
    public struct Statement: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let installmentPlanToken: String
        package let statementToken: String
    }
}

extension Lithic.Path.V1.FinancialAccount.InstallmentPlan {
    public func statement(_ statementToken: String) -> Lithic.Path.V1.FinancialAccount.InstallmentPlan.Statement {
        .init(contract: contract, financialAccountToken: financialAccountToken, installmentPlanToken: installmentPlanToken, statementToken: statementToken)
    }
}

extension Lithic.Path.V1.FinancialAccount.InstallmentPlan.Statement {
    public func get() async throws(Lithic.Failure) -> Lithic.InstallmentPlanStatementResponse {
        try await self.contract.v1.financialAccounts.installmentPlans.statements.get(
            financialAccountToken: self.financialAccountToken,
            installmentPlanToken: self.installmentPlanToken,
            statementToken: self.statementToken
        )
    }
}
