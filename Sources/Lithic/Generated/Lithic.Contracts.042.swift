public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Holds: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var holds: Lithic.Path.V1.Holds { .init(contract: contract) }
}
