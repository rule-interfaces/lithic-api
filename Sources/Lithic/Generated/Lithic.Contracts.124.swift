public import Coder
public import IETF_RFC_9562
public import Lithic_Contracts_1
public import Lithic_Types

extension Lithic.Path.V1 {
    public struct CardAuthorization: Sendable {
        package let contract: LithicContracts.API
        package let eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func cardAuthorization(_ eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.CardAuthorization { .init(contract: contract, eventToken: eventToken) }
}

extension Lithic.Path.V1.CardAuthorization {
    public func challengeResponse(response: LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse.Response) async throws(Lithic.Failure) {
        try await self.contract.v1.cardAuthorizations.challengeResponse(eventToken: self.eventToken, LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse(response: response))
    }
}
