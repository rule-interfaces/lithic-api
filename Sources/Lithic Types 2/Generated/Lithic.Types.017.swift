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
    public struct Tokenization: Hashable, Sendable, JSON.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Lithic.Tokenization.Status
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tokenRequestorName: Lithic.Tokenization.TokenRequestorName
        public var tokenUniqueReference: String
        public var tokenizationChannel: Lithic.Tokenization.TokenizationChannel
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deviceId: String?
        public var digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var events: [Lithic.TokenizationEvent]?
        public var tfaMethods: [Lithic.TfaMethod]?
        public var dpan: String?
        public var paymentAccountReferenceId: String?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.Tokenization.Status,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tokenRequestorName: Lithic.Tokenization.TokenRequestorName,
            tokenUniqueReference: String,
            tokenizationChannel: Lithic.Tokenization.TokenizationChannel,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deviceId: String? = nil,
            digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            events: [Lithic.TokenizationEvent]? = nil,
            tfaMethods: [Lithic.TfaMethod]? = nil,
            dpan: String? = nil,
            paymentAccountReferenceId: String? = nil
        ) {
            self.accountToken = accountToken
            self.cardToken = cardToken
            self.createdAt = createdAt
            self.status = status
            self.token = token
            self.tokenRequestorName = tokenRequestorName
            self.tokenUniqueReference = tokenUniqueReference
            self.tokenizationChannel = tokenizationChannel
            self.updatedAt = updatedAt
            self.deviceId = deviceId
            self.digitalCardArtToken = digitalCardArtToken
            self.events = events
            self.tfaMethods = tfaMethods
            self.dpan = dpan
            self.paymentAccountReferenceId = paymentAccountReferenceId
        }
    }
}

extension Lithic.Tokenization.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEACTIVATED": .deactivated
            case "INACTIVE": .inactive
            case "PAUSED": .paused
            case "PENDING_2FA": .pending2Fa
            case "PENDING_ACTIVATION": .pendingActivation
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deactivated: "DEACTIVATED"
        case .inactive: "INACTIVE"
        case .paused: "PAUSED"
        case .pending2Fa: "PENDING_2FA"
        case .pendingActivation: "PENDING_ACTIVATION"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.Tokenization.TokenRequestorName.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON_ONE": .amazonOne
            case "ANDROID_PAY": .androidPay
            case "APPLE_PAY": .applePay
            case "FACEBOOK": .facebook
            case "FITBIT_PAY": .fitbitPay
            case "GARMIN_PAY": .garminPay
            case "GOOGLE_PAY": .googlePay
            case "MICROSOFT_PAY": .microsoftPay
            case "NETFLIX": .netflix
            case "SAMSUNG_PAY": .samsungPay
            case "UNKNOWN": .unknown
            case "VISA_CHECKOUT": .visaCheckout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonOne: "AMAZON_ONE"
        case .androidPay: "ANDROID_PAY"
        case .applePay: "APPLE_PAY"
        case .facebook: "FACEBOOK"
        case .fitbitPay: "FITBIT_PAY"
        case .garminPay: "GARMIN_PAY"
        case .googlePay: "GOOGLE_PAY"
        case .microsoftPay: "MICROSOFT_PAY"
        case .netflix: "NETFLIX"
        case .samsungPay: "SAMSUNG_PAY"
        case .unknown: "UNKNOWN"
        case .visaCheckout: "VISA_CHECKOUT"
        case .other(let value): value
        }
    }
}

extension Lithic.Tokenization.TokenRequestorName {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("AMAZON_ONE"),
                        .string("ANDROID_PAY"),
                        .string("APPLE_PAY"),
                        .string("FACEBOOK"),
                        .string("FITBIT_PAY"),
                        .string("GARMIN_PAY"),
                        .string("GOOGLE_PAY"),
                        .string("MICROSOFT_PAY"),
                        .string("NETFLIX"),
                        .string("SAMSUNG_PAY"),
                        .string("UNKNOWN"),
                        .string("VISA_CHECKOUT"),
                    ].contains(json)
                {
                    return .choice(try Lithic.Tokenization.TokenRequestorName.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Lithic.Tokenization.TokenRequestorName.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.Tokenization.TokenRequestorName {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonOne
        case androidPay
        case applePay
        case facebook
        case fitbitPay
        case garminPay
        case googlePay
        case microsoftPay
        case netflix
        case samsungPay
        case unknown
        case visaCheckout
        case other(String)
    }
}

extension Lithic.Tokenization.TokenizationChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIGITAL_WALLET": .digitalWallet
            case "MERCHANT": .merchant
            case "AGENT_PAY": .agentPay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalWallet: "DIGITAL_WALLET"
        case .merchant: "MERCHANT"
        case .agentPay: "AGENT_PAY"
        case .other(let value): value
        }
    }
}

extension Lithic.Tokenization {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case inactive
        case paused
        case pending2Fa
        case pendingActivation
        case unknown
        case other(String)
    }
}

extension Lithic.Tokenization {
    public enum TokenRequestorName: Hashable, Sendable, JSON.Coded {
        indirect case choice(Lithic.Tokenization.TokenRequestorName.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Lithic.Tokenization {
    public enum TokenizationChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalWallet
        case merchant
        case agentPay
        case other(String)
    }
}
