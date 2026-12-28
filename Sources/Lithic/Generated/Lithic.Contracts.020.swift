public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1.AuthStream {
    public struct Secret: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.AuthStream {
    public var secret: Lithic.Path.V1.AuthStream.Secret { .init(contract: contract) }
}

extension Lithic.Path.V1.AuthStream.Secret {
    public func get() async throws(Lithic.Failure) -> LithicContracts1.V1.AuthStream.Secret.Reply.Get { try await self.contract.v1.authStream.secret.get() }
}
