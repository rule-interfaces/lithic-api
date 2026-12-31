public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct BlockchainRecipient: Sendable {
        package let contract: LithicContracts.API
        package let blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func blockchainRecipient(_ blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.BlockchainRecipient {
        .init(contract: contract, blockchainRecipientToken: blockchainRecipientToken)
    }
}

extension Lithic.Path.V1.BlockchainRecipient {
    public func get() async throws(Lithic.Failure) -> Lithic.BlockchainRecipient { try await self.contract.v1.blockchainRecipients.get(blockchainRecipientToken: self.blockchainRecipientToken) }
}
