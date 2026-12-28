public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageAttempt: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventSubscriptionToken: String
        public var eventToken: String
        public var response: String
        public var responseStatusCode: Int64
        public var status: Lithic.MessageAttempt.Status
        public var token: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventSubscriptionToken: String,
            eventToken: String,
            response: String,
            responseStatusCode: Int64,
            status: Lithic.MessageAttempt.Status,
            token: String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        ) {
            self.created = created
            self.eventSubscriptionToken = eventSubscriptionToken
            self.eventToken = eventToken
            self.response = response
            self.responseStatusCode = responseStatusCode
            self.status = status
            self.token = token
            self.url = url
        }
    }
}

extension Lithic.MessageAttempt.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAILED": .failed
            case "PENDING": .pending
            case "SENDING": .sending
            case "SUCCESS": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "FAILED"
        case .pending: "PENDING"
        case .sending: "SENDING"
        case .success: "SUCCESS"
        case .other(let value): value
        }
    }
}

extension Lithic.MessageAttempt {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case sending
        case success
        case other(String)
    }
}
