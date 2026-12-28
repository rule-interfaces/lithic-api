public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct FinancialAccount: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func financialAccount(_ financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.FinancialAccount {
        .init(contract: contract, financialAccountToken: financialAccountToken)
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public func get() async throws(Lithic.Failure) -> Lithic.FinancialAccountResponse { try await self.contract.v1.financialAccounts.get(financialAccountToken: self.financialAccountToken) }

    public func update(nickname: String? = nil) async throws(Lithic.Failure) -> Lithic.FinancialAccountResponse {
        try await self.contract.v1.financialAccounts.update(financialAccountToken: self.financialAccountToken, LithicContracts2.V1.FinancialAccounts.Request.Update(nickname: nickname))
    }

    public func registerAccountNumber(accountNumber: String) async throws(Lithic.Failure) {
        try await self.contract.v1.financialAccounts.registerAccountNumber(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.Request.RegisterAccountNumber(accountNumber: accountNumber)
        )
    }

    public func updateStatus(
        status: LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Status,
        substatus: LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Substatus? = nil,
        userDefinedStatus: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.FinancialAccountResponse {
        try await self.contract.v1.financialAccounts.updateStatus(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus(status: status, substatus: substatus, userDefinedStatus: userDefinedStatus)
        )
    }
}
