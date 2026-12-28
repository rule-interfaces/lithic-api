public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthRules: AuthRules.Interface, Sendable {
        public protocol Interface {
            var entities: LithicContracts.API.V2.AuthRules.Entities { get }
            var features: LithicContracts.API.V2.AuthRules.Features { get }
            var versions: LithicContracts.API.V2.AuthRules.Versions { get }
            var report: LithicContracts.API.V2.AuthRules.Report { get }
            var backtests: LithicContracts.API.V2.AuthRules.Backtests { get }
            var results: LithicContracts.API.V2.AuthRules.Results { get }
            func list(_ query: LithicContracts.API.V2.AuthRules.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Reply.List
            func create(_ request: Lithic.CreateAuthRuleRequest) async throws(Lithic.Failure) -> Lithic.AuthRule
            func get(authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.AuthRule
            func update(authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts.API.V2.AuthRules.Request.Update) async throws(Lithic.Failure) -> Lithic.AuthRule
            func delete(authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
            func draft(authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts.API.V2.AuthRules.Request.Draft) async throws(Lithic.Failure) -> Lithic.AuthRule
            func promote(authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.AuthRule
        }
    }
}

extension LithicContracts.API.V2.AuthRules: HTTP.Interface {}

extension LithicContracts.API.V2.AuthRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/auth_rules"
        HTTP.Query.form(LithicContracts.API.V2.AuthRules.Request.ListQuery.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/auth_rules"
        HTTP.Body.json(Lithic.CreateAuthRuleRequest.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/auth_rules/results")
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts.API.V2.AuthRules.Request.Update.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Draft: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "draft"
        HTTP.Body.json(LithicContracts.API.V2.AuthRules.Request.Draft.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Promote: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "promote"
    }
}

extension LithicContracts.API.V2.AuthRules {
    public enum Request {}
}

extension LithicContracts.API.V2.AuthRules.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardTags: [String: String]?
        public var scope: LithicContracts.API.V2.AuthRules.Request.ListQuery.Scope?
        public var eventStream: LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStream?
        public var eventStreams: Lithic.Joined<LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStreams>?

        public init(
            endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageSize: Int64? = nil,
            startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            cardTags: [String: String]? = nil,
            scope: LithicContracts.API.V2.AuthRules.Request.ListQuery.Scope? = nil,
            eventStream: LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStream? = nil,
            eventStreams: Lithic.Joined<LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStreams>? = nil
        ) {
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
            self.cardToken = cardToken
            self.accountToken = accountToken
            self.businessAccountToken = businessAccountToken
            self.cardTags = cardTags
            self.scope = scope
            self.eventStream = eventStream
            self.eventStreams = eventStreams
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: String?
        public var name: String?
        public var entities: Lithic.AuthRuleEntities?
        public var accountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var businessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var programLevel: Bool?
        public var excludedCardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludedAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludedBusinessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            state: String? = nil,
            name: String? = nil,
            entities: Lithic.AuthRuleEntities? = nil,
            accountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            businessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            programLevel: Bool? = nil,
            excludedCardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludedAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludedBusinessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.state = state
            self.name = name
            self.entities = entities
            self.accountTokens = accountTokens
            self.businessAccountTokens = businessAccountTokens
            self.cardTokens = cardTokens
            self.programLevel = programLevel
            self.excludedCardTokens = excludedCardTokens
            self.excludedAccountTokens = excludedAccountTokens
            self.excludedBusinessAccountTokens = excludedBusinessAccountTokens
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Draft: Hashable, Sendable, JSON.Coded {
        public var parameters: Lithic.AuthRuleParameters?

        public init(parameters: Lithic.AuthRuleParameters? = nil) {
            self.parameters = parameters
        }
    }
}

extension LithicContracts.API.V2.AuthRules {
    public enum Reply {}
}

extension LithicContracts.API.V2.AuthRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.AuthRule]
        public var hasMore: Bool

        public init(data: [Lithic.AuthRule], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStream {
    public var description: String { rawValue }
}

extension LithicContracts.API.V2.AuthRules.Request.ListQuery.EventStreams {
    public var description: String { rawValue }
}

extension LithicContracts.API.V2.AuthRules.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case program = "PROGRAM"
        case account = "ACCOUNT"
        case businessAccount = "BUSINESS_ACCOUNT"
        case card = "CARD"
        case any = "ANY"
    }
}

extension LithicContracts.API.V2.AuthRules.Request.ListQuery {
    public enum EventStream: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization = "AUTHORIZATION"
        case threeDsAuthentication = "THREE_DS_AUTHENTICATION"
        case tokenization = "TOKENIZATION"
        case achCreditReceipt = "ACH_CREDIT_RECEIPT"
        case achDebitReceipt = "ACH_DEBIT_RECEIPT"
        case cardTransactionUpdate = "CARD_TRANSACTION_UPDATE"
        case achPaymentUpdate = "ACH_PAYMENT_UPDATE"
        case asaFallbackAuthorization = "ASA_FALLBACK_AUTHORIZATION"
    }
}

extension LithicContracts.API.V2.AuthRules.Request.ListQuery {
    public enum EventStreams: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization = "AUTHORIZATION"
        case threeDsAuthentication = "THREE_DS_AUTHENTICATION"
        case tokenization = "TOKENIZATION"
        case achCreditReceipt = "ACH_CREDIT_RECEIPT"
        case achDebitReceipt = "ACH_DEBIT_RECEIPT"
        case cardTransactionUpdate = "CARD_TRANSACTION_UPDATE"
        case achPaymentUpdate = "ACH_PAYMENT_UPDATE"
        case asaFallbackAuthorization = "ASA_FALLBACK_AUTHORIZATION"
    }
}
