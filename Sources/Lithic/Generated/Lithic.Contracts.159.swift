public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct InstallmentPlan: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let installmentPlanToken: String
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public func installmentPlan(_ installmentPlanToken: String) -> Lithic.Path.V1.FinancialAccount.InstallmentPlan {
        .init(contract: contract, financialAccountToken: financialAccountToken, installmentPlanToken: installmentPlanToken)
    }
}

extension Lithic.Path.V1.FinancialAccount.InstallmentPlan {
    public func get() async throws(Lithic.Failure) -> Lithic.InstallmentPlanResponse {
        try await self.contract.v1.financialAccounts.installmentPlans.get(financialAccountToken: self.financialAccountToken, installmentPlanToken: self.installmentPlanToken)
    }
}
