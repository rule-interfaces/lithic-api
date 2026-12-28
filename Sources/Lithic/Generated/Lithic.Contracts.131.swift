public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Transaction {
    public struct EnhancedCommercialData: Sendable {
        package let contract: LithicContracts.API
        package let transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Transaction {
    public var enhancedCommercialData: Lithic.Path.V1.Transaction.EnhancedCommercialData { .init(contract: contract, transactionToken: transactionToken) }
}

extension Lithic.Path.V1.Transaction.EnhancedCommercialData {
    public func get() async throws(Lithic.Failure) -> Lithic.EnhancedDataListResponse { try await self.contract.v1.transactions.enhancedCommercialData.get(transactionToken: self.transactionToken) }
}
