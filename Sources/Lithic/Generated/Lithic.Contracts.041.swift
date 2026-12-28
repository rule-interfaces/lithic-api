public import Lithic_Types

extension Lithic.Path.V1 {
    public struct CreditProducts: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var creditProducts: Lithic.Path.V1.CreditProducts { .init(contract: contract) }
}
