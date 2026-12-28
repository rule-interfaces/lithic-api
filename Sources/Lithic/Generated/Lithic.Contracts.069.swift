public import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Simulate {
    public struct Tokenizations: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.Simulate {
    public var tokenizations: Lithic.Path.V1.Simulate.Tokenizations { .init(contract: contract) }
}

extension Lithic.Path.V1.Simulate.Tokenizations {
    public func create(
        cvv: String,
        expirationDate: String,
        pan: String,
        tokenizationSource: LithicContracts2.V1.Simulate.Tokenizations.Request.Create.TokenizationSource,
        accountScore: Int64? = nil,
        deviceScore: Int64? = nil,
        entity: String? = nil,
        walletRecommendedDecision: LithicContracts2.V1.Simulate.Tokenizations.Request.Create.WalletRecommendedDecision? = nil
    ) async throws(Lithic.Failure) -> Lithic.Tokenization {
        try await self.contract.v1.simulate.tokenizations.create(
            LithicContracts2.V1.Simulate.Tokenizations.Request.Create(
                cvv: cvv,
                expirationDate: expirationDate,
                pan: pan,
                tokenizationSource: tokenizationSource,
                accountScore: accountScore,
                deviceScore: deviceScore,
                entity: entity,
                walletRecommendedDecision: walletRecommendedDecision
            )
        )
    }
}
