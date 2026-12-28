public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct AccountActivityStep: Sendable {
        package let contract: LithicContracts.API
        package let transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func accountActivity(_ transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.AccountActivityStep { .init(contract: contract, transactionToken: transactionToken) }
}

extension Lithic.Path.V1.AccountActivityStep {
    public func get() async throws(Lithic.Failure) -> Lithic.BaseTransactionResponse { try await self.contract.v1.accountActivity.get(transactionToken: self.transactionToken) }
}
