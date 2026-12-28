public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension LithicContracts1.V1.Cards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WithPan: WithPan.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: LithicContracts1.V1.Cards.WithPan.Request.CreateQuery,
                _ headers: LithicContracts1.V1.Cards.WithPan.Request.CreateHeaders,
                _ request: LithicContracts1.V1.Cards.WithPan.Request.Create
            ) async throws(Lithic.Failure) -> Lithic.PciCardResponse
            func get(cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LithicContracts1.V1.Cards.WithPan.Request.GetQuery) async throws(Lithic.Failure) -> Lithic.PciCardResponse
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan: HTTP.Interface {}

extension LithicContracts1.V1.Cards.WithPan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards/with_pan"
        HTTP.Query.form(LithicContracts1.V1.Cards.WithPan.Request.CreateQuery.self)
        HTTP.Header.record(LithicContracts1.V1.Cards.WithPan.Request.CreateHeaders.self)
        HTTP.Body.json(LithicContracts1.V1.Cards.WithPan.Request.Create.self)
    }
}

extension LithicContracts1.V1.Cards.WithPan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "with_pan"
        HTTP.Query.form(LithicContracts1.V1.Cards.WithPan.Request.GetQuery.self)
    }
}

extension LithicContracts1.V1.Cards.WithPan {
    public enum Request {}
}

extension LithicContracts1.V1.Cards.WithPan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var include: Lithic.Joined<String>?

        public init(include: Lithic.Joined<String>? = nil) {
            self.include = include
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: LithicContracts1.V1.Cards.WithPan.Request.Create.TypeValue
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var carrier: Lithic.Carrier?
        public var digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var expMonth: String?
        public var expYear: String?
        public var memo: String?
        public var pin: String?
        public var productId: String?
        public var replacementFor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var replacementSubstatus: LithicContracts1.V1.Cards.WithPan.Request.Create.ReplacementSubstatus?
        public var replacementComment: String?
        public var replacementAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var shippingAddress: Lithic.ShippingAddress?
        public var shippingMethod: LithicContracts1.V1.Cards.WithPan.Request.Create.ShippingMethod?
        public var spendLimit: Int64?
        public var spendLimitDuration: LithicContracts1.V1.Cards.WithPan.Request.Create.SpendLimitDuration?
        public var state: LithicContracts1.V1.Cards.WithPan.Request.Create.State?
        public var tags: [String: String]?

        public init(
            type: LithicContracts1.V1.Cards.WithPan.Request.Create.TypeValue,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            carrier: Lithic.Carrier? = nil,
            digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            expMonth: String? = nil,
            expYear: String? = nil,
            memo: String? = nil,
            pin: String? = nil,
            productId: String? = nil,
            replacementFor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            replacementSubstatus: LithicContracts1.V1.Cards.WithPan.Request.Create.ReplacementSubstatus? = nil,
            replacementComment: String? = nil,
            replacementAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            shippingAddress: Lithic.ShippingAddress? = nil,
            shippingMethod: LithicContracts1.V1.Cards.WithPan.Request.Create.ShippingMethod? = nil,
            spendLimit: Int64? = nil,
            spendLimitDuration: LithicContracts1.V1.Cards.WithPan.Request.Create.SpendLimitDuration? = nil,
            state: LithicContracts1.V1.Cards.WithPan.Request.Create.State? = nil,
            tags: [String: String]? = nil
        ) {
            self.type = type
            self.accountToken = accountToken
            self.cardProgramToken = cardProgramToken
            self.bulkOrderToken = bulkOrderToken
            self.carrier = carrier
            self.digitalCardArtToken = digitalCardArtToken
            self.expMonth = expMonth
            self.expYear = expYear
            self.memo = memo
            self.pin = pin
            self.productId = productId
            self.replacementFor = replacementFor
            self.replacementSubstatus = replacementSubstatus
            self.replacementComment = replacementComment
            self.replacementAccountToken = replacementAccountToken
            self.shippingAddress = shippingAddress
            self.shippingMethod = shippingMethod
            self.spendLimit = spendLimit
            self.spendLimitDuration = spendLimitDuration
            self.state = state
            self.tags = tags
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: Lithic.Joined<String>?

        public init(include: Lithic.Joined<String>? = nil) {
            self.include = include
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LithicContracts1.V1.Cards.WithPan.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create.ReplacementSubstatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOST": .lost
            case "COMPROMISED": .compromised
            case "DAMAGED": .damaged
            case "END_USER_REQUEST": .endUserRequest
            case "ISSUER_REQUEST": .issuerRequest
            case "NOT_ACTIVE": .notActive
            case "SUSPICIOUS_ACTIVITY": .suspiciousActivity
            case "INTERNAL_REVIEW": .internalReview
            case "EXPIRED": .expired
            case "UNDELIVERABLE": .undeliverable
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lost: "LOST"
        case .compromised: "COMPROMISED"
        case .damaged: "DAMAGED"
        case .endUserRequest: "END_USER_REQUEST"
        case .issuerRequest: "ISSUER_REQUEST"
        case .notActive: "NOT_ACTIVE"
        case .suspiciousActivity: "SUSPICIOUS_ACTIVITY"
        case .internalReview: "INTERNAL_REVIEW"
        case .expired: "EXPIRED"
        case .undeliverable: "UNDELIVERABLE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create.ShippingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2_DAY": ._2Day
            case "BULK": .bulk
            case "EXPEDITED": .expedited
            case "EXPRESS": .express
            case "PRIORITY": .priority
            case "STANDARD": .standard
            case "STANDARD_WITH_TRACKING": .standardWithTracking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2Day: "2_DAY"
        case .bulk: "BULK"
        case .expedited: "EXPEDITED"
        case .express: "EXPRESS"
        case .priority: "PRIORITY"
        case .standard: "STANDARD"
        case .standardWithTracking: "STANDARD_WITH_TRACKING"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create.SpendLimitDuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANNUALLY": .annually
            case "FOREVER": .forever
            case "MONTHLY": .monthly
            case "TRANSACTION": .transaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annually: "ANNUALLY"
        case .forever: "FOREVER"
        case .monthly: "MONTHLY"
        case .transaction: "TRANSACTION"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MERCHANT_LOCKED": .merchantLocked
            case "PHYSICAL": .physical
            case "SINGLE_USE": .singleUse
            case "VIRTUAL": .virtual
            case "UNLOCKED": .unlocked
            case "DIGITAL_WALLET": .digitalWallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchantLocked: "MERCHANT_LOCKED"
        case .physical: "PHYSICAL"
        case .singleUse: "SINGLE_USE"
        case .virtual: "VIRTUAL"
        case .unlocked: "UNLOCKED"
        case .digitalWallet: "DIGITAL_WALLET"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create {
    public enum ReplacementSubstatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lost
        case compromised
        case damaged
        case endUserRequest
        case issuerRequest
        case notActive
        case suspiciousActivity
        case internalReview
        case expired
        case undeliverable
        case other
        case otherValue(String)
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create {
    public enum ShippingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2Day
        case bulk
        case expedited
        case express
        case priority
        case standard
        case standardWithTracking
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create {
    public enum SpendLimitDuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annually
        case forever
        case monthly
        case transaction
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case paused
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchantLocked
        case physical
        case singleUse
        case virtual
        case unlocked
        case digitalWallet
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.WithPan.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "type": type as Any,
                "accountToken": accountToken as Any,
                "cardProgramToken": cardProgramToken as Any,
                "bulkOrderToken": bulkOrderToken as Any,
                "carrier": carrier as Any,
                "digitalCardArtToken": digitalCardArtToken as Any,
                "expMonth": expMonth as Any,
                "expYear": expYear as Any,
                "memo": memo as Any,
                "pin": pin.map { _ in "hidden" } as Any,
                "productId": productId as Any,
                "replacementFor": replacementFor as Any,
                "replacementSubstatus": replacementSubstatus as Any,
                "replacementComment": replacementComment as Any,
                "replacementAccountToken": replacementAccountToken as Any,
                "shippingAddress": shippingAddress as Any,
                "shippingMethod": shippingMethod as Any,
                "spendLimit": spendLimit as Any,
                "spendLimitDuration": spendLimitDuration as Any,
                "state": state as Any,
                "tags": tags as Any,
            ],
            displayStyle: .struct
        )
    }
}
