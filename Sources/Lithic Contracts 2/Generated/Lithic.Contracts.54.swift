public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokenizations: Tokenizations.Interface, Sendable {
        public protocol Interface {
            func selectTfaMethod(
                tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod
            ) async throws(Lithic.Failure) -> Lithic.SelectTfaMethodResponse
            func submitTfa(
                tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.Tokenizations.Request.SubmitTfa
            ) async throws(Lithic.Failure) -> Lithic.SubmitTfaResponse
            func paymentCredentials(
                tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.Tokenizations.Request.PaymentCredentials
            ) async throws(Lithic.Failure) -> Lithic.CreatePaymentCredentialsResponse
            func list(_ query: LithicContracts2.V1.Tokenizations.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts2.V1.Tokenizations.Reply.List
            func get(tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.Tokenization
            func pause(tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
            func unpause(tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
            func deactivate(tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
            func activate(tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
            func resendActivationCode(
                tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.Tokenizations.Request.ResendActivationCode
            ) async throws(Lithic.Failure)
            func updateDigitalCardArt(
                tokenizationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.Tokenizations.Request.UpdateDigitalCardArt
            ) async throws(Lithic.Failure) -> Lithic.Tokenization
        }
    }
}

extension LithicContracts2.V1.Tokenizations: HTTP.Interface {}

extension LithicContracts2.V1.Tokenizations.SelectTfaMethod: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "select_tfa_method"
        HTTP.Body.json(LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod.self)
    }
}

extension LithicContracts2.V1.Tokenizations.SubmitTfa: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "submit_tfa"
        HTTP.Body.json(LithicContracts2.V1.Tokenizations.Request.SubmitTfa.self)
    }
}

extension LithicContracts2.V1.Tokenizations.PaymentCredentials: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "payment_credentials"
        HTTP.Body.json(LithicContracts2.V1.Tokenizations.Request.PaymentCredentials.self)
    }
}

extension LithicContracts2.V1.Tokenizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tokenizations"
        HTTP.Query.form(LithicContracts2.V1.Tokenizations.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.Tokenizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.Tokenizations.Pause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "pause"
    }
}

extension LithicContracts2.V1.Tokenizations.Unpause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "unpause"
    }
}

extension LithicContracts2.V1.Tokenizations.Deactivate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "deactivate"
    }
}

extension LithicContracts2.V1.Tokenizations.Activate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "activate"
    }
}

extension LithicContracts2.V1.Tokenizations.ResendActivationCode: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "resend_activation_code"
        HTTP.Body.json(LithicContracts2.V1.Tokenizations.Request.ResendActivationCode.self)
    }
}

extension LithicContracts2.V1.Tokenizations.UpdateDigitalCardArt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenizations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "update_digital_card_art"
        HTTP.Body.json(LithicContracts2.V1.Tokenizations.Request.UpdateDigitalCardArt.self)
    }
}

extension LithicContracts2.V1.Tokenizations {
    public enum Request {}
}

extension LithicContracts2.V1.Tokenizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectTfaMethod: Hashable, Sendable, JSON.Coded {
        public var method: LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod.Method

        public init(method: LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod.Method) {
            self.method = method
        }
    }
}

extension LithicContracts2.V1.Tokenizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitTfa: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension LithicContracts2.V1.Tokenizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCredentials: Hashable, Sendable, JSON.Coded {
        public var type: LithicContracts2.V1.Tokenizations.Request.PaymentCredentials.TypeValue
        public var mandate: Lithic.PaymentCredentialsMandate
        public var device: Lithic.PaymentCredentialsDevice

        public init(type: LithicContracts2.V1.Tokenizations.Request.PaymentCredentials.TypeValue, mandate: Lithic.PaymentCredentialsMandate, device: Lithic.PaymentCredentialsDevice) {
            self.type = type
            self.mandate = mandate
            self.device = device
        }
    }
}

extension LithicContracts2.V1.Tokenizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var tokenizationChannel: LithicContracts2.V1.Tokenizations.Request.ListQuery.TokenizationChannel?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            tokenizationChannel: LithicContracts2.V1.Tokenizations.Request.ListQuery.TokenizationChannel? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.accountToken = accountToken
            self.begin = begin
            self.cardToken = cardToken
            self.end = end
            self.tokenizationChannel = tokenizationChannel
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts2.V1.Tokenizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResendActivationCode: Hashable, Sendable, JSON.Coded {
        public var activationMethodType: LithicContracts2.V1.Tokenizations.Request.ResendActivationCode.ActivationMethodType?

        public init(activationMethodType: LithicContracts2.V1.Tokenizations.Request.ResendActivationCode.ActivationMethodType? = nil) {
            self.activationMethodType = activationMethodType
        }
    }
}

extension LithicContracts2.V1.Tokenizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDigitalCardArt: Hashable, Sendable, JSON.Coded {
        public var digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.digitalCardArtToken = digitalCardArtToken
        }
    }
}

extension LithicContracts2.V1.Tokenizations {
    public enum Reply {}
}

extension LithicContracts2.V1.Tokenizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.Tokenization]?
        public var hasMore: Bool?

        public init(data: [Lithic.Tokenization]? = nil, hasMore: Bool? = nil) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SMS": .sms
            case "EMAIL": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "SMS"
        case .email: "EMAIL"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Tokenizations.Request.SelectTfaMethod {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case email
        case other(String)
    }
}

extension LithicContracts2.V1.Tokenizations.Request.PaymentCredentials.TypeValue {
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

extension LithicContracts2.V1.Tokenizations.Request.PaymentCredentials {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autonomous
        case humanInTheLoop
        case recurring
        case other(String)
    }
}

extension LithicContracts2.V1.Tokenizations.Request.ListQuery.TokenizationChannel {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.Tokenizations.Request.ListQuery {
    public enum TokenizationChannel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digitalWallet = "DIGITAL_WALLET"
        case merchant = "MERCHANT"
        case agentPay = "AGENT_PAY"
        case all = "ALL"
    }
}

extension LithicContracts2.V1.Tokenizations.Request.ResendActivationCode.ActivationMethodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL_TO_CARDHOLDER_ADDRESS": .emailToCardholderAddress
            case "TEXT_TO_CARDHOLDER_NUMBER": .textToCardholderNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailToCardholderAddress: "EMAIL_TO_CARDHOLDER_ADDRESS"
        case .textToCardholderNumber: "TEXT_TO_CARDHOLDER_NUMBER"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Tokenizations.Request.ResendActivationCode {
    public enum ActivationMethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailToCardholderAddress
        case textToCardholderNumber
        case other(String)
    }
}
