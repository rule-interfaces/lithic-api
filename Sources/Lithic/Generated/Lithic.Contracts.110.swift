public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.AccountHolder {
    public struct Document: Sendable {
        package let contract: LithicContracts.API
        package let accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let documentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.AccountHolder {
    public func document(_ documentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.AccountHolder.Document {
        .init(contract: contract, accountHolderToken: accountHolderToken, documentToken: documentToken)
    }
}

extension Lithic.Path.V1.AccountHolder.Document {
    public func get() async throws(Lithic.Failure) -> Lithic.Document {
        try await self.contract.v1.accountHolders.documents.get(accountHolderToken: self.accountHolderToken, documentToken: self.documentToken)
    }
}
