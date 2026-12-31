public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct FinancialAccounts: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var financialAccounts: Lithic.Path.V1.FinancialAccounts { .init(contract: contract) }
}

extension Lithic.Path.V1.FinancialAccounts {
    public func list(
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        type: LithicContracts2.V1.FinancialAccounts.Request.ListQuery.TypeValue? = nil
    ) async throws(Lithic.Failure) -> Lithic.FinancialAccountsResponse {
        try await self.contract.v1.financialAccounts.list(LithicContracts2.V1.FinancialAccounts.Request.ListQuery(accountToken: accountToken, businessAccountToken: businessAccountToken, type: type))
    }

    public func create(
        nickname: String,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        isForBenefitOf: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.FinancialAccountResponse {
        try await self.contract.v1.financialAccounts.create(
            LithicContracts2.V1.FinancialAccounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            LithicContracts2.V1.FinancialAccounts.Request.Create(nickname: nickname, accountToken: accountToken, isForBenefitOf: isForBenefitOf)
        )
    }
}
