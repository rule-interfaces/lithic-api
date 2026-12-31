public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct FinancialTransaction: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let financialTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public func financialTransaction(_ financialTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.FinancialAccount.FinancialTransaction {
        .init(contract: contract, financialAccountToken: financialAccountToken, financialTransactionToken: financialTransactionToken)
    }
}

extension Lithic.Path.V1.FinancialAccount.FinancialTransaction {
    public func get() async throws(Lithic.Failure) -> Lithic.FinancialAccountTransaction {
        try await self.contract.v1.financialAccounts.financialTransactions.get(financialAccountToken: self.financialAccountToken, financialTransactionToken: self.financialTransactionToken)
    }
}
