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
    public struct LoanTapes: LoanTapes.Interface, Sendable {
        public protocol Interface {
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.FinancialAccounts.LoanTapes.Request.ListQuery
            ) async throws(Lithic.Failure) -> Lithic.LoanTapesResponse
            func get(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, loanTapeToken: String) async throws(Lithic.Failure) -> Lithic.LoanTapeResponse
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.LoanTapes: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.LoanTapes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "loan_tapes"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.LoanTapes.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.LoanTapes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "loan_tapes"
        \.loanTapeToken
    }
}

extension LithicContracts2.V1.FinancialAccounts.LoanTapes {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.LoanTapes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}
