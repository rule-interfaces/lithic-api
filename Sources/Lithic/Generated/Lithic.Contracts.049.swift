public import Lithic_Types

extension Lithic.Path.V1.Reports.Settlement {
    public struct Details: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Reports.Settlement {
    public var details: Lithic.Path.V1.Reports.Settlement.Details { .init(contract: contract) }
}
