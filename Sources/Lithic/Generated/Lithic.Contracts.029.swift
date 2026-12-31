public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Fraud: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var fraud: Lithic.Path.V1.Fraud { .init(contract: contract) }
}
