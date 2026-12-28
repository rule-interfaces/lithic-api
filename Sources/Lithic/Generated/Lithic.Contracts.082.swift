public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.ThreeDsDecisioning {
    public struct Secret: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.ThreeDsDecisioning {
    public var secret: Lithic.Path.V1.ThreeDsDecisioning.Secret { .init(contract: contract) }
}

extension Lithic.Path.V1.ThreeDsDecisioning.Secret {
    public func get() async throws(Lithic.Failure) -> LithicContracts2.V1.ThreeDsDecisioning.Secret.Reply.Get { try await self.contract.v1.threeDsDecisioning.secret.get() }
}
