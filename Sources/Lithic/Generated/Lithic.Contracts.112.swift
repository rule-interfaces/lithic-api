public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.AccountHolder {
    public struct Entity: Sendable {
        package let contract: LithicContracts.API
        package let accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.AccountHolder {
    public func entity(_ entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.AccountHolder.Entity {
        .init(contract: contract, accountHolderToken: accountHolderToken, entityToken: entityToken)
    }
}

extension Lithic.Path.V1.AccountHolder.Entity {
    public func delete() async throws(Lithic.Failure) -> Lithic.EntityResponse {
        try await self.contract.v1.accountHolders.entities.delete(accountHolderToken: self.accountHolderToken, entityToken: self.entityToken)
    }
}
