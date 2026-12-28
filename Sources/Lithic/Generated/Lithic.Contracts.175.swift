public import Lithic_Types

extension Lithic.Path {
    public struct V2: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path {
    public var v2: Lithic.Path.V2 { .init(contract: contract) }
}
