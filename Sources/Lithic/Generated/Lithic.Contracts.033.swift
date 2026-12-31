public import Lithic_Types

extension Lithic.Path.V1.Transactions {
    public struct Events: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Transactions {
    public var events: Lithic.Path.V1.Transactions.Events { .init(contract: contract) }
}
