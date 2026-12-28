public import Lithic_Types

extension Lithic.Path {
    public struct V1: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path {
    public var v1: Lithic.Path.V1 { .init(contract: contract) }
}
