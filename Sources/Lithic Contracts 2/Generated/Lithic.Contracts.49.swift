public import Coder
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types

extension LithicContracts2.V1.ThreeDsDecisioning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChallengeResponse: ChallengeResponse.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse: HTTP.Interface {}

extension LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/three_ds_decisioning/challenge_response"
        HTTP.Body.json(LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create.self)
    }
}

extension LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse {
    public enum Request {}
}

extension LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var challengeResponse: LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create.ChallengeResponse

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, challengeResponse: LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create.ChallengeResponse) {
            self.token = token
            self.challengeResponse = challengeResponse
        }
    }
}

extension LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create.ChallengeResponse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVE": .approve
            case "DECLINE_BY_CUSTOMER": .declineByCustomer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approve: "APPROVE"
        case .declineByCustomer: "DECLINE_BY_CUSTOMER"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse.Request.Create {
    public enum ChallengeResponse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case declineByCustomer
        case other(String)
    }
}
