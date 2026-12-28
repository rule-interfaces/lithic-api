public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CardAuthorizations: CardAuthorizations.Interface, Sendable {
        public protocol Interface {
            func challengeResponse(eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts1.V1.CardAuthorizations: HTTP.Interface {}

extension LithicContracts1.V1.CardAuthorizations.ChallengeResponse: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/card_authorizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "challenge_response"
        HTTP.Body.json(LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse.self)
    }
}

extension LithicContracts1.V1.CardAuthorizations {
    public enum Request {}
}

extension LithicContracts1.V1.CardAuthorizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChallengeResponse: Hashable, Sendable, JSON.Coded {
        public var response: LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse.Response

        public init(response: LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse.Response) {
            self.response = response
        }
    }
}

extension LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse.Response {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVE": .approve
            case "DECLINE": .decline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approve: "APPROVE"
        case .decline: "DECLINE"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.CardAuthorizations.Request.ChallengeResponse {
    public enum Response: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case decline
        case other(String)
    }
}
