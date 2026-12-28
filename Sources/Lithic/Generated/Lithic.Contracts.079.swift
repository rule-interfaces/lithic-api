public import Lithic_Types

extension Lithic.Path.V1 {
    public struct ThreeDsDecisioning: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var threeDsDecisioning: Lithic.Path.V1.ThreeDsDecisioning { .init(contract: contract) }
}
