import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.ThreeDsDecisioning.Secret {
    public struct Rotate: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.ThreeDsDecisioning.Secret {
    public var rotate: Lithic.Path.V1.ThreeDsDecisioning.Secret.Rotate { .init(contract: contract) }
}

extension Lithic.Path.V1.ThreeDsDecisioning.Secret.Rotate {
    public func create() async throws(Lithic.Failure) { try await self.contract.v1.threeDsDecisioning.secret.rotate.create() }
}
