public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.ThreeDsDecisioning {
    public struct ChallengeResponse: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.ThreeDsDecisioning {
    public var challengeResponse: Lithic.Path.V1.ThreeDsDecisioning.ChallengeResponse { .init(contract: contract) }
}

extension Lithic.Path.V1.ThreeDsDecisioning.ChallengeResponse {
    public func create(
        token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        challengeResponse: LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create.ChallengeResponse
    ) async throws(Lithic.Failure) {
        try await self.contract.v1.threeDsDecisioning.challengeResponse.create(
            LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create(token: token, challengeResponse: challengeResponse)
        )
    }
}
