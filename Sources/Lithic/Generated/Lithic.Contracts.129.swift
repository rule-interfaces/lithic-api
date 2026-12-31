public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct Transaction: Sendable {
        package let contract: LithicContracts.API
        package let transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func transaction(_ transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Transaction { .init(contract: contract, transactionToken: transactionToken) }
}

extension Lithic.Path.V1.Transaction {
    public func expireAuthorization() async throws(Lithic.Failure) { try await self.contract.v1.transactions.expireAuthorization(transactionToken: self.transactionToken) }

    public func route(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) {
        try await self.contract.v1.transactions.route(transactionToken: self.transactionToken, LithicContracts1.V1.Transactions.Request.Route(financialAccountToken: financialAccountToken))
    }

    public func get() async throws(Lithic.Failure) -> Lithic.CardTransaction { try await self.contract.v1.transactions.get(transactionToken: self.transactionToken) }
}
