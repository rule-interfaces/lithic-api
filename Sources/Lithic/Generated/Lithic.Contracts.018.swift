public import Lithic_Types

extension Lithic.Path.V1 {
    public struct AuthStream: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var authStream: Lithic.Path.V1.AuthStream { .init(contract: contract) }
}
