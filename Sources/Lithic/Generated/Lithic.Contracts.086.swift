public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.TokenizationDecisioning {
    public struct Secret: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.TokenizationDecisioning {
    public var secret: Lithic.Path.V1.TokenizationDecisioning.Secret { .init(contract: contract) }
}

extension Lithic.Path.V1.TokenizationDecisioning.Secret {
    public func get() async throws(Lithic.Failure) -> LithicContracts2.V1.TokenizationDecisioning.Secret.Reply.Get { try await self.contract.v1.tokenizationDecisioning.secret.get() }
}
