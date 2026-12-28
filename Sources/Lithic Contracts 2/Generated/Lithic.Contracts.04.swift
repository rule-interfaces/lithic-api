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
    public struct FinancialTransactions: FinancialTransactions.Interface, Sendable {
        public protocol Interface {
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery
            ) async throws(Lithic.Failure) -> LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Reply.List
            func get(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                financialTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Lithic.Failure) -> Lithic.FinancialAccountTransaction
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "financial_transactions"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "financial_transactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var category: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Category?
        public var result: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Result?
        public var status: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Status?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            category: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Category? = nil,
            result: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Result? = nil,
            status: LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Status? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.category = category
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

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions {
    public enum Reply {}
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.FinancialAccountTransaction]
        public var hasMore: Bool

        public init(data: [Lithic.FinancialAccountTransaction], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Result {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach = "ACH"
        case card = "CARD"
        case `internal` = "INTERNAL"
        case transfer = "TRANSFER"
    }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery {
    public enum Result: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case approved = "APPROVED"
        case declined = "DECLINED"
    }
}

extension LithicContracts2.V1.FinancialAccounts.FinancialTransactions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case declined = "DECLINED"
        case expired = "EXPIRED"
        case pending = "PENDING"
        case returned = "RETURNED"
        case settled = "SETTLED"
        case voided = "VOIDED"
    }
}
