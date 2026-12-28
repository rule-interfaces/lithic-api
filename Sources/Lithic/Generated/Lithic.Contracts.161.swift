public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount.InstallmentPlan {
    public struct Statements: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let installmentPlanToken: String
    }
}

extension Lithic.Path.V1.FinancialAccount.InstallmentPlan {
    public var statements: Lithic.Path.V1.FinancialAccount.InstallmentPlan.Statements {
        .init(contract: contract, financialAccountToken: financialAccountToken, installmentPlanToken: installmentPlanToken)
    }
}

extension Lithic.Path.V1.FinancialAccount.InstallmentPlan.Statements {
    public func list(
        begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        state: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery.State? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.InstallmentPlanStatementsResponse {
        try await self.contract.v1.financialAccounts.installmentPlans.statements.list(
            financialAccountToken: self.financialAccountToken,
            installmentPlanToken: self.installmentPlanToken,
            LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery(
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                pageSize: pageSize,
                state: state,
                startingAfter: startingAfter
            )
        )
    }
}
