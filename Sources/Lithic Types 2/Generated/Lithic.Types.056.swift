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
    public struct ExternalPaymentResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Lithic.ExternalPaymentResponse.Status
        public let family: Lithic.ExternalPaymentResponse.Family
        public var result: Lithic.ExternalPaymentResponse.Result
        public var category: Lithic.ExternalPaymentResponse.Category
        public var settledAmount: Int64
        public var pendingAmount: Int64
        public var currency: String
        public var events: [Lithic.ExternalPaymentEvent]
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var paymentType: Lithic.ExternalPaymentResponse.PaymentType
        public var userDefinedId: String?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.ExternalPaymentResponse.Status,
            result: Lithic.ExternalPaymentResponse.Result,
            category: Lithic.ExternalPaymentResponse.Category,
            settledAmount: Int64,
            pendingAmount: Int64,
            currency: String,
            events: [Lithic.ExternalPaymentEvent],
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            paymentType: Lithic.ExternalPaymentResponse.PaymentType,
            userDefinedId: String? = nil
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.result = result
            self.category = category
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.currency = currency
            self.events = events
            self.financialAccountToken = financialAccountToken
            self.paymentType = paymentType
            self.userDefinedId = userDefinedId
            self.family = .externalPayment
        }

        private init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.ExternalPaymentResponse.Status,
            family: Lithic.ExternalPaymentResponse.Family,
            result: Lithic.ExternalPaymentResponse.Result,
            category: Lithic.ExternalPaymentResponse.Category,
            settledAmount: Int64,
            pendingAmount: Int64,
            currency: String,
            events: [Lithic.ExternalPaymentEvent],
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            paymentType: Lithic.ExternalPaymentResponse.PaymentType,
            userDefinedId: String?
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.family = family
            self.result = result
            self.category = category
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.currency = currency
            self.events = events
            self.financialAccountToken = financialAccountToken
            self.paymentType = paymentType
            self.userDefinedId = userDefinedId
        }
    }
}

extension Lithic.ExternalPaymentResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SETTLED": .settled
            case "DECLINED": .declined
            case "REVERSED": .reversed
            case "CANCELED": .canceled
            case "RETURNED": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .settled: "SETTLED"
        case .declined: "DECLINED"
        case .reversed: "REVERSED"
        case .canceled: "CANCELED"
        case .returned: "RETURNED"
        case .other(let value): value
        }
    }
}

extension Lithic.ExternalPaymentResponse.Family {
    public var description: String { rawValue }
}

extension Lithic.ExternalPaymentResponse.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Lithic.ExternalPaymentResponse.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXTERNAL_WIRE": .externalWire
            case "EXTERNAL_ACH": .externalAch
            case "EXTERNAL_CHECK": .externalCheck
            case "EXTERNAL_FEDNOW": .externalFednow
            case "EXTERNAL_RTP": .externalRtp
            case "EXTERNAL_STABLECOIN": .externalStablecoin
            case "EXTERNAL_TRANSFER": .externalTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .externalWire: "EXTERNAL_WIRE"
        case .externalAch: "EXTERNAL_ACH"
        case .externalCheck: "EXTERNAL_CHECK"
        case .externalFednow: "EXTERNAL_FEDNOW"
        case .externalRtp: "EXTERNAL_RTP"
        case .externalStablecoin: "EXTERNAL_STABLECOIN"
        case .externalTransfer: "EXTERNAL_TRANSFER"
        case .other(let value): value
        }
    }
}

extension Lithic.ExternalPaymentResponse.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEPOSIT": .deposit
            case "WITHDRAWAL": .withdrawal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deposit: "DEPOSIT"
        case .withdrawal: "WITHDRAWAL"
        case .other(let value): value
        }
    }
}

extension Lithic.ExternalPaymentResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case settled
        case declined
        case reversed
        case canceled
        case returned
        case other(String)
    }
}

extension Lithic.ExternalPaymentResponse {
    public enum Family: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalPayment = "EXTERNAL_PAYMENT"
    }
}

extension Lithic.ExternalPaymentResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.ExternalPaymentResponse {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case externalWire
        case externalAch
        case externalCheck
        case externalFednow
        case externalRtp
        case externalStablecoin
        case externalTransfer
        case other(String)
    }
}

extension Lithic.ExternalPaymentResponse {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deposit
        case withdrawal
        case other(String)
    }
}
