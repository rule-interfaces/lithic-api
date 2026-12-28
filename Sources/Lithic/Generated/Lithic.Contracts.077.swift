public import Lithic_Types

extension Lithic.Path.V1 {
    public struct ThreeDsAuthentication: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var threeDsAuthentication: Lithic.Path.V1.ThreeDsAuthentication { .init(contract: contract) }
}
