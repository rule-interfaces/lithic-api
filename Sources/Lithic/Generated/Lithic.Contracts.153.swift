public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct LoanTapeConfiguration: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var loanTapeConfiguration: Lithic.Path.V1.FinancialAccount.LoanTapeConfiguration { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.LoanTapeConfiguration {
    public func get() async throws(Lithic.Failure) -> Lithic.LoanTapeConfiguration {
        try await self.contract.v1.financialAccounts.loanTapeConfiguration.get(financialAccountToken: self.financialAccountToken)
    }
}
