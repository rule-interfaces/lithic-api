public import Lithic_Types

extension Lithic {
    public struct Path: Sendable {
        package let contract: LithicContracts.API

        public init(_ api: LithicContracts.API) { contract = api }
    }
}

extension Lithic.Path {
    public struct V1: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path {
    public var v1: Lithic.Path.V1 { .init(contract: contract) }
}
