public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.Fraud {
    public struct Transaction: Sendable {
        package let contract: LithicContracts.API
        package let transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Fraud {
    public func transaction(_ transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.Fraud.Transaction { .init(contract: contract, transactionToken: transactionToken) }
}

extension Lithic.Path.V1.Fraud.Transaction {
    public func get() async throws(Lithic.Failure) -> Lithic.FraudReportResponse { try await self.contract.v1.fraud.transactions.get(transactionToken: self.transactionToken) }

    public func update(
        fraudStatus: LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudStatus,
        fraudType: LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudType? = nil,
        comment: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.FraudReportResponse {
        try await self.contract.v1.fraud.transactions.update(
            transactionToken: self.transactionToken,
            LithicContracts1.V1.Fraud.Transactions.Request.Update(fraudStatus: fraudStatus, fraudType: fraudType, comment: comment)
        )
    }
}
