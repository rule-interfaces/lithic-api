public import Lithic_Types

extension Lithic.Path.V1.Reports.Settlement {
    public struct Summary: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Reports.Settlement {
    public var summary: Lithic.Path.V1.Reports.Settlement.Summary { .init(contract: contract) }
}
