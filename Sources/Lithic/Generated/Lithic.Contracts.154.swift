public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.FinancialAccount {
    public struct InstallmentPlans: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var installmentPlans: Lithic.Path.V1.FinancialAccount.InstallmentPlans { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.InstallmentPlans {
    public func list(
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        state: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery.State? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.InstallmentPlansResponse {
        try await self.contract.v1.financialAccounts.installmentPlans.list(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery(endingBefore: endingBefore, pageSize: pageSize, state: state, startingAfter: startingAfter)
        )
    }
}
