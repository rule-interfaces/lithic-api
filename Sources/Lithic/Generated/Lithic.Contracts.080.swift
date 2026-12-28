public import Lithic_Types

extension Lithic.Path.V1.ThreeDsDecisioning {
    public struct Simulate: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.ThreeDsDecisioning {
    public var simulate: Lithic.Path.V1.ThreeDsDecisioning.Simulate { .init(contract: contract) }
}
