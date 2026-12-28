public import Lithic_Types

extension Lithic.Path.V1 {
    public struct Reports: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var reports: Lithic.Path.V1.Reports { .init(contract: contract) }
}
