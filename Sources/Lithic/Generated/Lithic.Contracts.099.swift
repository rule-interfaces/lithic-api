public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.TransactionMonitoring {
    public struct Queue: Sendable {
        package let contract: LithicContracts.API
        package let queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.TransactionMonitoring {
    public func queue(_ queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.TransactionMonitoring.Queue { .init(contract: contract, queueToken: queueToken) }
}

extension Lithic.Path.V1.TransactionMonitoring.Queue {
    public func get() async throws(Lithic.Failure) -> Lithic.Queue { try await self.contract.v1.transactionMonitoring.queues.get(queueToken: self.queueToken) }

    public func update(name: String? = nil, description: String? = nil, allowedResolutions: [String]? = nil) async throws(Lithic.Failure) -> Lithic.Queue {
        try await self.contract.v1.transactionMonitoring.queues.update(
            queueToken: self.queueToken,
            LithicContracts2.V1.TransactionMonitoring.Queues.Request.Update(name: name, description: description, allowedResolutions: allowedResolutions)
        )
    }

    public func delete() async throws(Lithic.Failure) { try await self.contract.v1.transactionMonitoring.queues.delete(queueToken: self.queueToken) }
}
