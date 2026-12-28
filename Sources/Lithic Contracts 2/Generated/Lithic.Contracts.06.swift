public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts2.V1.FinancialAccounts.Statements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LineItems: LineItems.Interface, Sendable {
        public protocol Interface {
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                statementToken: String,
                _ query: LithicContracts2.V1.FinancialAccounts.Statements.LineItems.Request.ListQuery
            ) async throws(Lithic.Failure) -> Lithic.StatementLineItemsResponse
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Statements.LineItems: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.Statements.LineItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "statements"
        \.statementToken
        "line_items"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.Statements.LineItems.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Statements.LineItems {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.Statements.LineItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, pageSize: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}
