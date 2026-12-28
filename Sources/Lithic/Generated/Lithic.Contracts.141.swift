public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct ExternalBankAccount: Sendable {
        package let contract: LithicContracts.API
        package let externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func externalBankAccount(_ externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.ExternalBankAccount {
        .init(contract: contract, externalBankAccountToken: externalBankAccountToken)
    }
}

extension Lithic.Path.V1.ExternalBankAccount {
    public func get() async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse { try await self.contract.v1.externalBankAccounts.get(externalBankAccountToken: self.externalBankAccountToken) }

    public func update(
        owner: String? = nil,
        ownerType: LithicContracts1.V1.ExternalBankAccounts.Request.Update.OwnerType? = nil,
        name: String? = nil,
        companyId: String? = nil,
        address: Lithic.ExternalBankAccountAddress? = nil,
        dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        doingBusinessAs: String? = nil,
        userDefinedId: String? = nil,
        type: LithicContracts1.V1.ExternalBankAccounts.Request.Update.TypeValue? = nil
    ) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse {
        try await self.contract.v1.externalBankAccounts.update(
            externalBankAccountToken: self.externalBankAccountToken,
            LithicContracts1.V1.ExternalBankAccounts.Request.Update(
                owner: owner,
                ownerType: ownerType,
                name: name,
                companyId: companyId,
                address: address,
                dob: dob,
                doingBusinessAs: doingBusinessAs,
                userDefinedId: userDefinedId,
                type: type
            )
        )
    }

    public func microDeposits(microDeposits: [Int64]) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse {
        try await self.contract.v1.externalBankAccounts.microDeposits(
            externalBankAccountToken: self.externalBankAccountToken,
            LithicContracts1.V1.ExternalBankAccounts.Request.MicroDeposits(microDeposits: microDeposits)
        )
    }

    public func pause() async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse {
        try await self.contract.v1.externalBankAccounts.pause(externalBankAccountToken: self.externalBankAccountToken)
    }

    public func retryMicroDeposits(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse {
        try await self.contract.v1.externalBankAccounts.retryMicroDeposits(
            externalBankAccountToken: self.externalBankAccountToken,
            LithicContracts1.V1.ExternalBankAccounts.Request.RetryMicroDeposits(financialAccountToken: financialAccountToken)
        )
    }

    public func retryPrenote(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse {
        try await self.contract.v1.externalBankAccounts.retryPrenote(
            externalBankAccountToken: self.externalBankAccountToken,
            LithicContracts1.V1.ExternalBankAccounts.Request.RetryPrenote(financialAccountToken: financialAccountToken)
        )
    }

    public func setVerificationMethod(
        verificationMethod: LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod.VerificationMethod,
        financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse {
        try await self.contract.v1.externalBankAccounts.setVerificationMethod(
            externalBankAccountToken: self.externalBankAccountToken,
            LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod(verificationMethod: verificationMethod, financialAccountToken: financialAccountToken)
        )
    }

    public func unpause() async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse {
        try await self.contract.v1.externalBankAccounts.unpause(externalBankAccountToken: self.externalBankAccountToken)
    }
}
