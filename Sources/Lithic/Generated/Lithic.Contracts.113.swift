public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct Account: Sendable {
        package let contract: LithicContracts.API
        package let accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func account(_ accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Account { .init(contract: contract, accountToken: accountToken) }
}

extension Lithic.Path.V1.Account {
    public func get() async throws(Lithic.Failure) -> Lithic.AccountConfiguration { try await self.contract.v1.accounts.get(accountToken: self.accountToken) }

    public func update(
        dailySpendLimit: Int64? = nil,
        lifetimeSpendLimit: Int64? = nil,
        monthlySpendLimit: Int64? = nil,
        state: LithicContracts1.V1.Accounts.Request.Update.State? = nil,
        substatus: LithicContracts1.V1.Accounts.Request.Update.Substatus? = nil,
        comment: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.AccountConfiguration {
        try await self.contract.v1.accounts.update(
            accountToken: self.accountToken,
            LithicContracts1.V1.Accounts.Request.Update(
                dailySpendLimit: dailySpendLimit,
                lifetimeSpendLimit: lifetimeSpendLimit,
                monthlySpendLimit: monthlySpendLimit,
                state: state,
                substatus: substatus,
                comment: comment
            )
        )
    }
}
