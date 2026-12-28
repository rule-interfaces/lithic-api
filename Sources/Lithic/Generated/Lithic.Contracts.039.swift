public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct BlockchainRecipients: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var blockchainRecipients: Lithic.Path.V1.BlockchainRecipients { .init(contract: contract) }
}

extension Lithic.Path.V1.BlockchainRecipients {
    public func create(
        chain: String,
        address: String,
        owner: String,
        ownerType: LithicContracts1.V1.BlockchainRecipients.Request.Create.OwnerType,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        addressTag: String? = nil,
        name: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.BlockchainRecipient {
        try await self.contract.v1.blockchainRecipients.create(
            LithicContracts1.V1.BlockchainRecipients.Request.Create(chain: chain, address: address, owner: owner, ownerType: ownerType, accountToken: accountToken, addressTag: addressTag, name: name)
        ).body
    }

    public func createReply(
        chain: String,
        address: String,
        owner: String,
        ownerType: LithicContracts1.V1.BlockchainRecipients.Request.Create.OwnerType,
        accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        addressTag: String? = nil,
        name: String? = nil
    ) async throws(Lithic.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Lithic.BlockchainRecipient> {
        try await self.contract.v1.blockchainRecipients.create(
            LithicContracts1.V1.BlockchainRecipients.Request.Create(chain: chain, address: address, owner: owner, ownerType: ownerType, accountToken: accountToken, addressTag: addressTag, name: name)
        )
    }
}
