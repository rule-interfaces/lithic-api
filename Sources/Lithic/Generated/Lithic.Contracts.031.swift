public import Lithic_Types

extension Lithic.Path.V1.Fraud {
    public struct Transactions: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Fraud {
    public var transactions: Lithic.Path.V1.Fraud.Transactions { .init(contract: contract) }
}
