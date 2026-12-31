public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct OpenToBuy: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var openToBuy: Lithic.Path.V1.FinancialAccount.OpenToBuy { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.OpenToBuy {
    public func get() async throws(Lithic.Failure) -> Lithic.OpenToBuy { try await self.contract.v1.financialAccounts.openToBuy.get(financialAccountToken: self.financialAccountToken) }
}
