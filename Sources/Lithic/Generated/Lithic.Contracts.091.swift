public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.TransactionMonitoring {
    public struct Queues: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.TransactionMonitoring {
    public var queues: Lithic.Path.V1.TransactionMonitoring.Queues { .init(contract: contract) }
}

extension Lithic.Path.V1.TransactionMonitoring.Queues {
    public func list(
        startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageSize: Int64? = nil
    ) async throws(Lithic.Failure) -> LithicContracts2.V1.TransactionMonitoring.Queues.Reply.List {
        try await self.contract.v1.transactionMonitoring.queues.list(
            LithicContracts2.V1.TransactionMonitoring.Queues.Request.ListQuery(startingAfter: startingAfter, endingBefore: endingBefore, pageSize: pageSize)
        )
    }

    public func create(name: String, description: String? = nil, allowedResolutions: [String]? = nil) async throws(Lithic.Failure) -> Lithic.Queue {
        try await self.contract.v1.transactionMonitoring.queues.create(
            LithicContracts2.V1.TransactionMonitoring.Queues.Request.Create(name: name, description: description, allowedResolutions: allowedResolutions)
        )
    }
}
