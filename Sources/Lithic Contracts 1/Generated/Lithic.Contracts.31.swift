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
public import Lithic_Types_2

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            var enhancedCommercialData: LithicContracts1.V1.Transactions.EnhancedCommercialData { get }
            var events: LithicContracts1.V1.Transactions.Events { get }
            func expireAuthorization(transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
            func route(transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Transactions.Request.Route) async throws(Lithic.Failure)
            func list(_ query: LithicContracts1.V1.Transactions.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.ListTransactionsResponse
            func get(transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.CardTransaction
        }
    }
}

extension LithicContracts1.V1.Transactions: HTTP.Interface {}

extension LithicContracts1.V1.Transactions.ExpireAuthorization: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "expire_authorization"
    }
}

extension LithicContracts1.V1.Transactions.Route: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "route"
        HTTP.Body.json(LithicContracts1.V1.Transactions.Request.Route.self)
    }
}

extension LithicContracts1.V1.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transactions"
        HTTP.Query.form(LithicContracts1.V1.Transactions.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.Transactions {
    public enum Request {}
}

extension LithicContracts1.V1.Transactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.financialAccountToken = financialAccountToken
        }
    }
}

extension LithicContracts1.V1.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var result: LithicContracts1.V1.Transactions.Request.ListQuery.Result?
        public var status: LithicContracts1.V1.Transactions.Request.ListQuery.Status?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            result: LithicContracts1.V1.Transactions.Request.ListQuery.Result? = nil,
            status: LithicContracts1.V1.Transactions.Request.ListQuery.Status? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.accountToken = accountToken
            self.cardToken = cardToken
            self.result = result
            self.status = status
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.Transactions.Request.ListQuery.Result {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.Transactions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.Transactions.Request.ListQuery {
    public enum Result: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case approved = "APPROVED"
        case declined = "DECLINED"
    }
}

extension LithicContracts1.V1.Transactions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case voided = "VOIDED"
        case settled = "SETTLED"
        case declined = "DECLINED"
        case expired = "EXPIRED"
    }
}
