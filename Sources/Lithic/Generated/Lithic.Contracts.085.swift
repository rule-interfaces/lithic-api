public import Lithic_Types

extension Lithic.Path.V1 {
    public struct TokenizationDecisioning: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var tokenizationDecisioning: Lithic.Path.V1.TokenizationDecisioning { .init(contract: contract) }
}
