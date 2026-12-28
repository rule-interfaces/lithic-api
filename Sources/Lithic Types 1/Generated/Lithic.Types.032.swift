public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCredentialsMandate: Hashable, Sendable, JSON.Coded {
        public var frequency: Lithic.PaymentCredentialsMandate.Frequency
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var amount: Int64
        public var merchant: Lithic.PaymentCredentialsMandate.Merchant

        public init(frequency: Lithic.PaymentCredentialsMandate.Frequency, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, amount: Int64, merchant: Lithic.PaymentCredentialsMandate.Merchant) {
            self.frequency = frequency
            self.expiresAt = expiresAt
            self.amount = amount
            self.merchant = merchant
        }
    }
}

extension Lithic.PaymentCredentialsMandate.Frequency {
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

extension Lithic.PaymentCredentialsMandate {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case weekly
        case monthly
        case yearly
        case other(String)
    }
}

extension Lithic.PaymentCredentialsMandate {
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
