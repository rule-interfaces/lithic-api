public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct Payments: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var payments: Lithic.Path.V1.Simulate.Payments { .init(contract: contract) }
}
