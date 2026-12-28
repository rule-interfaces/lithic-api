public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct AccountHolder: Sendable {
        package let contract: LithicContracts.API
        package let accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func accountHolder(_ accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.AccountHolder { .init(contract: contract, accountHolderToken: accountHolderToken) }
}

extension Lithic.Path.V1.AccountHolder {
    public func get() async throws(Lithic.Failure) -> Lithic.AccountHolder { try await self.contract.v1.accountHolders.get(accountHolderToken: self.accountHolderToken) }

    public func update(_ request: LithicContracts1.V1.AccountHolders.Request.UpdateBody) async throws(Lithic.Failure) -> LithicContracts1.V1.AccountHolders.Reply.Update {
        try await self.contract.v1.accountHolders.update(accountHolderToken: self.accountHolderToken, request)
    }
}
