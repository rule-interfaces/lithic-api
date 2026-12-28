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

extension LithicContracts2.V1.FinancialAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InstallmentPlans: InstallmentPlans.Interface, Sendable {
        public protocol Interface {
            var statements: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Statements { get }
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery
            ) async throws(Lithic.Failure) -> Lithic.InstallmentPlansResponse
            func get(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, installmentPlanToken: String) async throws(Lithic.Failure) -> Lithic.InstallmentPlanResponse
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "installment_plans"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "installment_plans"
        \.installmentPlanToken
    }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var pageSize: Int64?
        public var state: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery.State?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, pageSize: Int64? = nil, state: LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery.State? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.state = state
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.FinancialAccounts.InstallmentPlans.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case active = "ACTIVE"
        case rebuildInProgress = "REBUILD_IN_PROGRESS"
        case fullyPaid = "FULLY_PAID"
        case cancelled = "CANCELLED"
    }
}
