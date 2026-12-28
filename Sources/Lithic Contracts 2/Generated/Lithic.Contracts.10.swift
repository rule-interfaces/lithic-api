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

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statements: Statements.Interface, Sendable {
        public protocol Interface {
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                installmentPlanToken: String,
                _ query: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery
            ) async throws(Lithic.Failure) -> Lithic.InstallmentPlanStatementsResponse
            func get(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                installmentPlanToken: String,
                statementToken: String
            ) async throws(Lithic.Failure) -> Lithic.InstallmentPlanStatementResponse
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "installment_plans"
        \.installmentPlanToken
        "statements"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "installment_plans"
        \.installmentPlanToken
        "statements"
        \.statementToken
    }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var state: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery.State?
        public var startingAfter: String?

        public init(
            begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            state: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery.State? = nil,
            startingAfter: String? = nil
        ) {
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.state = state
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case active = "ACTIVE"
        case rebuildInProgress = "REBUILD_IN_PROGRESS"
        case fullyPaid = "FULLY_PAID"
        case cancelled = "CANCELLED"
    }
}
