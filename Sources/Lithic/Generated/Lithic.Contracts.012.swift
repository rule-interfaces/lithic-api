public import Lithic_Types

extension Lithic {
    public struct Path: Sendable {
        package let contract: LithicContracts.API

        public init(_ api: LithicContracts.API) { contract = api }
    }
}
