public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.AccountHolder {
    public struct Documents: Sendable {
        package let contract: LithicContracts.API
        package let accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.AccountHolder {
    public var documents: Lithic.Path.V1.AccountHolder.Documents { .init(contract: contract, accountHolderToken: accountHolderToken) }
}

extension Lithic.Path.V1.AccountHolder.Documents {
    public func get() async throws(Lithic.Failure) -> LithicContracts1.V1.AccountHolders.Documents.Reply.GetAccountHolderToken {
        try await self.contract.v1.accountHolders.documents.get(accountHolderToken: self.accountHolderToken)
    }

    public func create(
        documentType: LithicContracts1.V1.AccountHolders.Documents.Request.Create.DocumentType,
        entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(Lithic.Failure) -> Lithic.Document {
        try await self.contract.v1.accountHolders.documents.create(
            accountHolderToken: self.accountHolderToken,
            LithicContracts1.V1.AccountHolders.Documents.Request.Create(documentType: documentType, entityToken: entityToken)
        )
    }
}
