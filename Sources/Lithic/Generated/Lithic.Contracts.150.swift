public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct Holds: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var holds: Lithic.Path.V1.FinancialAccount.Holds { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.Holds {
    public func list(
        status: LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery.Status? = nil,
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.HoldsResponse {
        try await self.contract.v1.financialAccounts.holds.list(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery(status: status, begin: begin, endingBefore: endingBefore, end: end, pageSize: pageSize, startingAfter: startingAfter)
        )
    }

    public func create(
        amount: Int64,
        memo: String? = nil,
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        expirationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        userDefinedId: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.HoldTransaction {
        try await self.contract.v1.financialAccounts.holds.create(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.Holds.Request.Create(amount: amount, memo: memo, token: token, expirationDatetime: expirationDatetime, userDefinedId: userDefinedId)
        )
    }
}
