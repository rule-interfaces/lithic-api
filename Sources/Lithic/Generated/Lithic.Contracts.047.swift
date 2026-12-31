public import Lithic_Types

extension Lithic.Path.V1.Reports {
    public struct Settlement: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Reports {
    public var settlement: Lithic.Path.V1.Reports.Settlement { .init(contract: contract) }
}
