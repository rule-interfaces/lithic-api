public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct BookTransfer: Sendable {
        package let contract: LithicContracts.API
        package let bookTransferToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func bookTransfer(_ bookTransferToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.BookTransfer { .init(contract: contract, bookTransferToken: bookTransferToken) }
}

extension Lithic.Path.V1.BookTransfer {
    public func get() async throws(Lithic.Failure) -> Lithic.BookTransferTransaction { try await self.contract.v1.bookTransfers.get(bookTransferToken: self.bookTransferToken) }

    public func retry(retryToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BookTransferTransaction {
        try await self.contract.v1.bookTransfers.retry(bookTransferToken: self.bookTransferToken, LithicContracts2.V1.BookTransfers.Request.Retry(retryToken: retryToken))
    }

    public func reverse(memo: String? = nil) async throws(Lithic.Failure) -> Lithic.BookTransferTransaction {
        try await self.contract.v1.bookTransfers.reverse(bookTransferToken: self.bookTransferToken, LithicContracts2.V1.BookTransfers.Request.Reverse(memo: memo))
    }
}
