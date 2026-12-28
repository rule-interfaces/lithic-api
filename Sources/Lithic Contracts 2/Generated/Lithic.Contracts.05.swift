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

extension LithicContracts2.V1.FinancialAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Holds: Holds.Interface, Sendable {
        public protocol Interface {
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery
            ) async throws(Lithic.Failure) -> Lithic.HoldsResponse
            func create(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.FinancialAccounts.Holds.Request.Create
            ) async throws(Lithic.Failure) -> Lithic.HoldTransaction
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Holds: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.Holds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "holds"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Holds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "holds"
        HTTP.Body.json(LithicContracts2.V1.FinancialAccounts.Holds.Request.Create.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Holds {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.Holds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery.Status?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            status: LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery.Status? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.status = status
            self.begin = begin
            self.endingBefore = endingBefore
            self.end = end
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Holds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var memo: String?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var expirationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userDefinedId: String?

        public init(
            amount: Int64,
            memo: String? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            expirationDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userDefinedId: String? = nil
        ) {
            self.amount = amount
            self.memo = memo
            self.token = token
            self.expirationDatetime = expirationDatetime
            self.userDefinedId = userDefinedId
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.FinancialAccounts.Holds.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case settled = "SETTLED"
        case expired = "EXPIRED"
        case voided = "VOIDED"
    }
}
