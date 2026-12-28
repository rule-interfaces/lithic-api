public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_4648
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_4648
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cards: Cards.Interface, Sendable {
        public protocol Interface {
            var signals: LithicContracts1.V1.Cards.Signals { get }
            var withPan: LithicContracts1.V1.Cards.WithPan { get }
            var searchByPan: LithicContracts1.V1.Cards.SearchByPan { get }
            var balances: LithicContracts1.V1.Cards.Balances { get }
            var financialTransactions: LithicContracts1.V1.Cards.FinancialTransactions { get }
            var spendLimits: LithicContracts1.V1.Cards.SpendLimits { get }
            func list(_ query: LithicContracts1.V1.Cards.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.Cards.Reply.List
            func create(_ headers: LithicContracts1.V1.Cards.Request.CreateHeaders, _ request: LithicContracts1.V1.Cards.Request.Create) async throws(Lithic.Failure) -> Lithic.PciCardResponse
            func get(cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.PciCardResponse
            func update(cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Cards.Request.Update) async throws(Lithic.Failure) -> Lithic.PciCardResponse
            func provision(
                cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.Cards.Request.Provision
            ) async throws(Lithic.Failure) -> LithicContracts1.V1.Cards.Reply.Provision
            func webProvision(
                cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.Cards.Request.WebProvision
            ) async throws(Lithic.Failure) -> Lithic.WebPushProvisioningResponse
            func reissue(cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Cards.Request.Reissue) async throws(Lithic.Failure) -> Lithic.PciCardResponse
            func renew(cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Cards.Request.Renew) async throws(Lithic.Failure) -> Lithic.PciCardResponse
            func reassignAccount(
                cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.Cards.Request.ReassignAccount
            ) async throws(Lithic.Failure) -> Lithic.PciCardResponse
            func convertPhysical(
                cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.Cards.Request.ConvertPhysical
            ) async throws(Lithic.Failure) -> Lithic.PciCardResponse
            func embedValue(cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Cards.Request.EmbedValue) async throws(Lithic.Failure) -> Lithic.EmbedSessionResponse
            func tokenizations(cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Cards.Request.Tokenizations) async throws(Lithic.Failure) -> Lithic.Tokenization
        }
    }
}

extension LithicContracts1.V1.Cards: HTTP.Interface {}

extension LithicContracts1.V1.Cards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/cards"
        HTTP.Query.form(LithicContracts1.V1.Cards.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.Cards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Header.record(LithicContracts1.V1.Cards.Request.CreateHeaders.self)
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.Create.self)
    }
}

extension LithicContracts1.V1.Cards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.Cards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.Update.self)
    }
}

extension LithicContracts1.V1.Cards.Provision: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "provision"
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.Provision.self)
    }
}

extension LithicContracts1.V1.Cards.WebProvision: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "web_provision"
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.WebProvision.self)
    }
}

extension LithicContracts1.V1.Cards.Reissue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reissue"
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.Reissue.self)
    }
}

extension LithicContracts1.V1.Cards.Renew: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "renew"
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.Renew.self)
    }
}

extension LithicContracts1.V1.Cards.ReassignAccount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reassign_account"
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.ReassignAccount.self)
    }
}

extension LithicContracts1.V1.Cards.ConvertPhysical: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "convert_physical"
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.ConvertPhysical.self)
    }
}

extension LithicContracts1.V1.Cards.EmbedValue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "embed"
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.EmbedValue.self)
    }
}

extension LithicContracts1.V1.Cards.Tokenizations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/cards"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tokenizations"
        HTTP.Body.json(LithicContracts1.V1.Cards.Request.Tokenizations.self)
    }
}

extension LithicContracts1.V1.Cards {
    public enum Request {}
}

extension LithicContracts1.V1.Cards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var state: LithicContracts1.V1.Cards.Request.ListQuery.State?
        public var memo: String?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            state: LithicContracts1.V1.Cards.Request.ListQuery.State? = nil,
            memo: String? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.accountToken = accountToken
            self.state = state
            self.memo = memo
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: LithicContracts1.V1.Cards.Request.Create.TypeValue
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
        public var replacementSubstatus: LithicContracts1.V1.Cards.Request.Create.ReplacementSubstatus?
        public var replacementComment: String?
        public var replacementAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var shippingAddress: Lithic.ShippingAddress?
        public var shippingMethod: LithicContracts1.V1.Cards.Request.Create.ShippingMethod?
        public var spendLimit: Int64?
        public var spendLimitDuration: LithicContracts1.V1.Cards.Request.Create.SpendLimitDuration?
        public var state: LithicContracts1.V1.Cards.Request.Create.State?
        public var tags: [String: String]?

        public init(
            type: LithicContracts1.V1.Cards.Request.Create.TypeValue,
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
            replacementSubstatus: LithicContracts1.V1.Cards.Request.Create.ReplacementSubstatus? = nil,
            replacementComment: String? = nil,
            replacementAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            shippingAddress: Lithic.ShippingAddress? = nil,
            shippingMethod: LithicContracts1.V1.Cards.Request.Create.ShippingMethod? = nil,
            spendLimit: Int64? = nil,
            spendLimitDuration: LithicContracts1.V1.Cards.Request.Create.SpendLimitDuration? = nil,
            state: LithicContracts1.V1.Cards.Request.Create.State? = nil,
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

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var memo: String?
        public var networkProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pin: String?
        public var pinStatus: String?
        public var spendLimit: Int64?
        public var spendLimitDuration: LithicContracts1.V1.Cards.Request.Update.SpendLimitDuration?
        public var state: LithicContracts1.V1.Cards.Request.Update.State?
        public var tags: [String: String]?
        public var substatus: LithicContracts1.V1.Cards.Request.Update.Substatus?
        public var comment: String?

        public init(
            digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            memo: String? = nil,
            networkProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pin: String? = nil,
            pinStatus: String? = nil,
            spendLimit: Int64? = nil,
            spendLimitDuration: LithicContracts1.V1.Cards.Request.Update.SpendLimitDuration? = nil,
            state: LithicContracts1.V1.Cards.Request.Update.State? = nil,
            tags: [String: String]? = nil,
            substatus: LithicContracts1.V1.Cards.Request.Update.Substatus? = nil,
            comment: String? = nil
        ) {
            self.digitalCardArtToken = digitalCardArtToken
            self.memo = memo
            self.networkProgramToken = networkProgramToken
            self.pin = pin
            self.pinStatus = pinStatus
            self.spendLimit = spendLimit
            self.spendLimitDuration = spendLimitDuration
            self.state = state
            self.tags = tags
            self.substatus = substatus
            self.comment = comment
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provision: Hashable, Sendable, JSON.Coded {
        public var certificate: IETF.RFC.`4648`.Base64.Bytes?
        public var clientWalletAccountId: String?
        public var clientDeviceId: String?
        public var digitalWallet: LithicContracts1.V1.Cards.Request.Provision.DigitalWallet?
        public var nonce: IETF.RFC.`4648`.Base64.Bytes?
        public var nonceSignature: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            certificate: IETF.RFC.`4648`.Base64.Bytes? = nil,
            clientWalletAccountId: String? = nil,
            clientDeviceId: String? = nil,
            digitalWallet: LithicContracts1.V1.Cards.Request.Provision.DigitalWallet? = nil,
            nonce: IETF.RFC.`4648`.Base64.Bytes? = nil,
            nonceSignature: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.certificate = certificate
            self.clientWalletAccountId = clientWalletAccountId
            self.clientDeviceId = clientDeviceId
            self.digitalWallet = digitalWallet
            self.nonce = nonce
            self.nonceSignature = nonceSignature
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebProvision: Hashable, Sendable, JSON.Coded {
        public var digitalWallet: LithicContracts1.V1.Cards.Request.WebProvision.DigitalWallet?
        public var serverSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var clientDeviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var clientWalletAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            digitalWallet: LithicContracts1.V1.Cards.Request.WebProvision.DigitalWallet? = nil,
            serverSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            clientDeviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            clientWalletAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.digitalWallet = digitalWallet
            self.serverSessionId = serverSessionId
            self.clientDeviceId = clientDeviceId
            self.clientWalletAccountId = clientWalletAccountId
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reissue: Hashable, Sendable, JSON.Coded {
        public var carrier: Lithic.Carrier?
        public var productId: String?
        public var shippingAddress: Lithic.ShippingAddress?
        public var shippingMethod: LithicContracts1.V1.Cards.Request.Reissue.ShippingMethod?

        public init(
            carrier: Lithic.Carrier? = nil,
            productId: String? = nil,
            shippingAddress: Lithic.ShippingAddress? = nil,
            shippingMethod: LithicContracts1.V1.Cards.Request.Reissue.ShippingMethod? = nil
        ) {
            self.carrier = carrier
            self.productId = productId
            self.shippingAddress = shippingAddress
            self.shippingMethod = shippingMethod
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Renew: Hashable, Sendable, JSON.Coded {
        public var shippingAddress: Lithic.ShippingAddress
        public var carrier: Lithic.Carrier?
        public var expMonth: String?
        public var expYear: String?
        public var productId: String?
        public var shippingMethod: LithicContracts1.V1.Cards.Request.Renew.ShippingMethod?

        public init(
            shippingAddress: Lithic.ShippingAddress,
            carrier: Lithic.Carrier? = nil,
            expMonth: String? = nil,
            expYear: String? = nil,
            productId: String? = nil,
            shippingMethod: LithicContracts1.V1.Cards.Request.Renew.ShippingMethod? = nil
        ) {
            self.shippingAddress = shippingAddress
            self.carrier = carrier
            self.expMonth = expMonth
            self.expYear = expYear
            self.productId = productId
            self.shippingMethod = shippingMethod
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReassignAccount: Hashable, Sendable, JSON.Coded {
        public var newAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(newAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.newAccountToken = newAccountToken
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertPhysical: Hashable, Sendable, JSON.Coded {
        public var shippingAddress: Lithic.ShippingAddress
        public var carrier: Lithic.Carrier?
        public var productId: String?
        public var shippingMethod: LithicContracts1.V1.Cards.Request.ConvertPhysical.ShippingMethod?

        public init(
            shippingAddress: Lithic.ShippingAddress,
            carrier: Lithic.Carrier? = nil,
            productId: String? = nil,
            shippingMethod: LithicContracts1.V1.Cards.Request.ConvertPhysical.ShippingMethod? = nil
        ) {
            self.shippingAddress = shippingAddress
            self.carrier = carrier
            self.productId = productId
            self.shippingMethod = shippingMethod
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbedValue: Hashable, Sendable, JSON.Coded {
        public var type: LithicContracts1.V1.Cards.Request.EmbedValue.TypeValue
        public var targetOrigin: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var expiration: Int64?
        public var maxPinLength: Int64?

        public init(type: LithicContracts1.V1.Cards.Request.EmbedValue.TypeValue, targetOrigin: Coder::Coder.Text<IETF.RFC.`3986`.URI>, expiration: Int64? = nil, maxPinLength: Int64? = nil) {
            self.type = type
            self.targetOrigin = targetOrigin
            self.expiration = expiration
            self.maxPinLength = maxPinLength
        }
    }
}

extension LithicContracts1.V1.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tokenizations: Hashable, Sendable, JSON.Coded {
        public let type: LithicContracts1.V1.Cards.Request.Tokenizations.TypeValue
        public var agentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(agentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.agentToken = agentToken
            self.type = .agent
        }

        private init(type: LithicContracts1.V1.Cards.Request.Tokenizations.TypeValue, agentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.type = type
            self.agentToken = agentToken
        }
    }
}

extension LithicContracts1.V1.Cards {
    public enum Reply {}
}

extension LithicContracts1.V1.Cards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.NonPciCardResponse]
        public var hasMore: Bool

        public init(data: [Lithic.NonPciCardResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.Cards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provision: Hashable, Sendable, JSON.Coded {
        public var provisioningPayload: LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload?

        public init(provisioningPayload: LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload? = nil) {
            self.provisioningPayload = provisioningPayload
        }
    }
}

extension LithicContracts1.V1.Cards.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.Cards.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case closed = "CLOSED"
        case open = "OPEN"
        case paused = "PAUSED"
        case pendingActivation = "PENDING_ACTIVATION"
        case pendingFulfillment = "PENDING_FULFILLMENT"
    }
}

extension LithicContracts1.V1.Cards.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LithicContracts1.V1.Cards.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension LithicContracts1.V1.Cards.Request.Create.ReplacementSubstatus {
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

extension LithicContracts1.V1.Cards.Request.Create.ShippingMethod {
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

extension LithicContracts1.V1.Cards.Request.Create.SpendLimitDuration {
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

extension LithicContracts1.V1.Cards.Request.Create.State {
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

extension LithicContracts1.V1.Cards.Request.Create.TypeValue {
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

extension LithicContracts1.V1.Cards.Request.Create {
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

extension LithicContracts1.V1.Cards.Request.Create {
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

extension LithicContracts1.V1.Cards.Request.Create {
    public enum SpendLimitDuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annually
        case forever
        case monthly
        case transaction
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case paused
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.Request.Create {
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

extension LithicContracts1.V1.Cards.Request.Create: Swift.CustomReflectable {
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

extension LithicContracts1.V1.Cards.Request.Update.SpendLimitDuration {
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

extension LithicContracts1.V1.Cards.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLOSED": .closed
            case "OPEN": .open
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "CLOSED"
        case .open: "OPEN"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.Request.Update.Substatus {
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

extension LithicContracts1.V1.Cards.Request.Update {
    public enum SpendLimitDuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annually
        case forever
        case monthly
        case transaction
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case paused
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.Request.Update {
    public enum Substatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension LithicContracts1.V1.Cards.Request.Update: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "digitalCardArtToken": digitalCardArtToken as Any,
                "memo": memo as Any,
                "networkProgramToken": networkProgramToken as Any,
                "pin": pin.map { _ in "hidden" } as Any,
                "pinStatus": pinStatus as Any,
                "spendLimit": spendLimit as Any,
                "spendLimitDuration": spendLimitDuration as Any,
                "state": state as Any,
                "tags": tags as Any,
                "substatus": substatus as Any,
                "comment": comment as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension LithicContracts1.V1.Cards.Request.Provision.DigitalWallet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPLE_PAY": .applePay
            case "GOOGLE_PAY": .googlePay
            case "SAMSUNG_PAY": .samsungPay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "APPLE_PAY"
        case .googlePay: "GOOGLE_PAY"
        case .samsungPay: "SAMSUNG_PAY"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.Request.Provision {
    public enum DigitalWallet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case googlePay
        case samsungPay
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("activationData")
        public var activationData: String?
        @Named("ephemeralPublicKey")
        public var ephemeralPublicKey: String?
        @Named("encryptedData")
        public var encryptedData: String?

        public init(activationData: String? = nil, ephemeralPublicKey: String? = nil, encryptedData: String? = nil) {
            self.activationData = activationData
            self.ephemeralPublicKey = ephemeralPublicKey
            self.encryptedData = encryptedData
        }
    }
}

extension LithicContracts1.V1.Cards.Reply.Provision {
    public enum ProvisioningPayload: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(LithicContracts1.V1.Cards.Reply.Provision.ProvisioningPayload.Object)
        case other(JSON)
    }
}

extension LithicContracts1.V1.Cards.Request.WebProvision.DigitalWallet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPLE_PAY": .applePay
            case "GOOGLE_PAY": .googlePay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "APPLE_PAY"
        case .googlePay: "GOOGLE_PAY"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.Request.WebProvision {
    public enum DigitalWallet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case googlePay
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.Request.Reissue.ShippingMethod {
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

extension LithicContracts1.V1.Cards.Request.Reissue {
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

extension LithicContracts1.V1.Cards.Request.Renew.ShippingMethod {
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

extension LithicContracts1.V1.Cards.Request.Renew {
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

extension LithicContracts1.V1.Cards.Request.ConvertPhysical.ShippingMethod {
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

extension LithicContracts1.V1.Cards.Request.ConvertPhysical {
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

extension LithicContracts1.V1.Cards.Request.EmbedValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD_EMBED": .cardEmbed
            case "PIN_SETTING_EMBED": .pinSettingEmbed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardEmbed: "CARD_EMBED"
        case .pinSettingEmbed: "PIN_SETTING_EMBED"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Cards.Request.EmbedValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardEmbed
        case pinSettingEmbed
        case other(String)
    }
}

extension LithicContracts1.V1.Cards.Request.Tokenizations.TypeValue {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.Cards.Request.Tokenizations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent = "AGENT"
    }
}
