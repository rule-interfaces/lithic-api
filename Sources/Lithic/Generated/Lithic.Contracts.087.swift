public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.TokenizationDecisioning.Secret {
    public struct Rotate: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.TokenizationDecisioning.Secret {
    public var rotate: Lithic.Path.V1.TokenizationDecisioning.Secret.Rotate { .init(contract: contract) }
}

extension Lithic.Path.V1.TokenizationDecisioning.Secret.Rotate {
    public func create() async throws(Lithic.Failure) -> LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Reply.Create {
        try await self.contract.v1.tokenizationDecisioning.secret.rotate.create()
    }
}
