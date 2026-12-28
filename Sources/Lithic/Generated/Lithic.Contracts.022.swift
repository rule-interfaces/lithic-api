public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Balances: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var balances: Lithic.Path.V1.Balances { .init(contract: contract) }
}

extension Lithic.Path.V1.Balances {
    public func list(
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        financialAccountType: LithicContracts1.V1.Balances.Request.ListQuery.FinancialAccountType? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.Balances.Reply.List {
        try await self.contract.v1.balances.list(
            LithicContracts1.V1.Balances.Request.ListQuery(accountToken: accountToken, businessAccountToken: businessAccountToken, balanceDate: balanceDate, financialAccountType: financialAccountType)
        )
    }
}
