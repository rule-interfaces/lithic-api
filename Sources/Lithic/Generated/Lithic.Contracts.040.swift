public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct ExternalBankAccounts: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var externalBankAccounts: Lithic.Path.V1.ExternalBankAccounts { .init(contract: contract) }
}

extension Lithic.Path.V1.ExternalBankAccounts {
    public func list(
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accountTypes: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.AccountTypes]? = nil,
        countries: [String]? = nil,
        ownerTypes: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.OwnerTypes]? = nil,
        states: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.States]? = nil,
        verificationStates: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.VerificationStates]? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.BankAccountsApiResponse {
        try await self.contract.v1.externalBankAccounts.list(
            LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery(
                accountToken: accountToken,
                accountTypes: accountTypes,
                countries: countries,
                ownerTypes: ownerTypes,
                states: states,
                verificationStates: verificationStates,
                endingBefore: endingBefore,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }

    public func create(_ request: LithicContracts1.V1.ExternalBankAccounts.Request.CreateBody) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse {
        try await self.contract.v1.externalBankAccounts.create(request)
    }
}
