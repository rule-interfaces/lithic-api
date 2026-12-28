public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCredentialsMandateResponse: Hashable, Sendable, JSON.Coded {
        public var frequency: Lithic.PaymentCredentialsMandateResponse.Frequency
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var amount: Int64
        public var merchant: Lithic.PaymentCredentialsMandateResponse.Merchant
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Lithic.PaymentCredentialsMandateResponse.Status

        public init(
            frequency: Lithic.PaymentCredentialsMandateResponse.Frequency,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            amount: Int64,
            merchant: Lithic.PaymentCredentialsMandateResponse.Merchant,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Lithic.PaymentCredentialsMandateResponse.Status
        ) {
            self.frequency = frequency
            self.expiresAt = expiresAt
            self.amount = amount
            self.merchant = merchant
            self.token = token
            self.status = status
        }
    }
}

extension Lithic.PaymentCredentialsMandateResponse.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_TIME": .oneTime
            case "WEEKLY": .weekly
            case "MONTHLY": .monthly
            case "YEARLY": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneTime: "ONE_TIME"
        case .weekly: "WEEKLY"
        case .monthly: "MONTHLY"
        case .yearly: "YEARLY"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentCredentialsMandateResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETED": .completed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentCredentialsMandateResponse {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case weekly
        case monthly
        case yearly
        case other(String)
    }
}

extension Lithic.PaymentCredentialsMandateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String

        public init(name: String, url: String) {
            self.name = name
            self.url = url
        }
    }
}

extension Lithic.PaymentCredentialsMandateResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case cancelled
        case other(String)
    }
}
