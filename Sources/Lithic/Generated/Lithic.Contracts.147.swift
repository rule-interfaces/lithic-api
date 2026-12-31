public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct CreditConfiguration: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var creditConfiguration: Lithic.Path.V1.FinancialAccount.CreditConfiguration { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.CreditConfiguration {
    public func get() async throws(Lithic.Failure) -> Lithic.FinancialAccountCreditConfigResponse {
        try await self.contract.v1.financialAccounts.creditConfiguration.get(financialAccountToken: self.financialAccountToken)
    }

    public func update(
        creditLimit: Int64? = nil,
        externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        creditProductToken: String? = nil,
        tier: String? = nil,
        autoCollectionConfiguration: Lithic.AutoCollectionConfigurationRequest? = nil
    ) async throws(Lithic.Failure) -> Lithic.FinancialAccountCreditConfigResponse {
        try await self.contract.v1.financialAccounts.creditConfiguration.update(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Request.Update(
                creditLimit: creditLimit,
                externalBankAccountToken: externalBankAccountToken,
                creditProductToken: creditProductToken,
                tier: tier,
                autoCollectionConfiguration: autoCollectionConfiguration
            )
        )
    }
}
