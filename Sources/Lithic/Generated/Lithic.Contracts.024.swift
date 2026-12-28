public import Lithic_Types

extension Lithic.Path.V1 {
    public struct CardAuthorizations: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var cardAuthorizations: Lithic.Path.V1.CardAuthorizations { .init(contract: contract) }
}
