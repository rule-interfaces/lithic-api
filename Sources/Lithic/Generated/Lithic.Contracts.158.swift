public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct LoanTape: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let loanTapeToken: String
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public func loanTape(_ loanTapeToken: String) -> Lithic.Path.V1.FinancialAccount.LoanTape { .init(contract: contract, financialAccountToken: financialAccountToken, loanTapeToken: loanTapeToken) }
}

extension Lithic.Path.V1.FinancialAccount.LoanTape {
    public func get() async throws(Lithic.Failure) -> Lithic.LoanTapeResponse {
        try await self.contract.v1.financialAccounts.loanTapes.get(financialAccountToken: self.financialAccountToken, loanTapeToken: self.loanTapeToken)
    }
}
