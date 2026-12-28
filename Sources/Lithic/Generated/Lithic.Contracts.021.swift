import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.AuthStream.Secret {
    public struct Rotate: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.AuthStream.Secret {
    public var rotate: Lithic.Path.V1.AuthStream.Secret.Rotate { .init(contract: contract) }
}

extension Lithic.Path.V1.AuthStream.Secret.Rotate {
    public func create() async throws(Lithic.Failure) { try await self.contract.v1.authStream.secret.rotate.create() }
}
