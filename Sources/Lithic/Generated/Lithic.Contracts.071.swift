public import Lithic_Types

extension Lithic.Path.V1.Simulate {
    public struct AccountHolders: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var accountHolders: Lithic.Path.V1.Simulate.AccountHolders { .init(contract: contract) }
}
