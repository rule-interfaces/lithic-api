public import Lithic_Types

extension Lithic.Path.V1 {
    public struct TransactionMonitoring: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var transactionMonitoring: Lithic.Path.V1.TransactionMonitoring { .init(contract: contract) }
}
