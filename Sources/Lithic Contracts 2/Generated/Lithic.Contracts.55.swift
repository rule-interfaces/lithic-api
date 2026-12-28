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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts2.V1.TransactionMonitoring.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func list(
                caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Request.ListQuery
            ) async throws(Lithic.Failure) -> LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Reply.List
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity: HTTP.Interface {}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "activity"
        HTTP.Query.form(LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity {
    public enum Request {}
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?

        public init(startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, pageSize: Int64? = nil) {
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
            self.pageSize = pageSize
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity {
    public enum Reply {}
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.CaseActivity]
        public var hasMore: Bool

        public init(data: [Lithic.CaseActivity], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
