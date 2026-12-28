public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePaymentCredentialsResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var agentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Lithic.CreatePaymentCredentialsResponse.Status
        public var type: Lithic.CreatePaymentCredentialsResponse.TypeValue
        public var mandate: Lithic.PaymentCredentialsMandateResponse
        public var credentials: Lithic.PaymentCredentials
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            agentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Lithic.CreatePaymentCredentialsResponse.Status,
            type: Lithic.CreatePaymentCredentialsResponse.TypeValue,
            mandate: Lithic.PaymentCredentialsMandateResponse,
            credentials: Lithic.PaymentCredentials,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.token = token
            self.tokenizationToken = tokenizationToken
            self.agentToken = agentToken
            self.status = status
            self.type = type
            self.mandate = mandate
            self.credentials = credentials
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Lithic.CreatePaymentCredentialsResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEACTIVATED": .deactivated
            case "COMPLETED": .completed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deactivated: "DEACTIVATED"
        case .completed: "COMPLETED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Lithic.CreatePaymentCredentialsResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTONOMOUS": .autonomous
            case "HUMAN_IN_THE_LOOP": .humanInTheLoop
            case "RECURRING": .recurring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autonomous: "AUTONOMOUS"
        case .humanInTheLoop: "HUMAN_IN_THE_LOOP"
        case .recurring: "RECURRING"
        case .other(let value): value
        }
    }
}

extension Lithic.CreatePaymentCredentialsResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case completed
        case cancelled
        case other(String)
    }
}

extension Lithic.CreatePaymentCredentialsResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autonomous
        case humanInTheLoop
        case recurring
        case other(String)
    }
}
