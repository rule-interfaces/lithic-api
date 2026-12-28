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
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts2.V1.FinancialAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statements: Statements.Interface, Sendable {
        public protocol Interface {
            var lineItems: LithicContracts2.V1.FinancialAccounts.Statements.LineItems { get }
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.FinancialAccounts.Statements.Request.ListQuery
            ) async throws(Lithic.Failure) -> Lithic.StatementsResponse
            func get(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, statementToken: String) async throws(Lithic.Failure) -> Lithic.StatementResponse
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Statements: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.Statements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "statements"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.Statements.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Statements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "statements"
        \.statementToken
    }
}

extension LithicContracts2.V1.FinancialAccounts.Statements {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.Statements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?
        public var includeInitialStatements: Bool?

        public init(
            begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil,
            includeInitialStatements: Bool? = nil
        ) {
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
            self.includeInitialStatements = includeInitialStatements
        }
    }
}
