public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts2.V1.Reports.Settlement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            func list(
                reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
                _ query: LithicContracts2.V1.Reports.Settlement.Details.Request.ListQuery
            ) async throws(Lithic.Failure) -> LithicContracts2.V1.Reports.Settlement.Details.Reply.List
        }
    }
}

extension LithicContracts2.V1.Reports.Settlement.Details: HTTP.Interface {}

extension LithicContracts2.V1.Reports.Settlement.Details.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reports/settlement/details"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.self)
        HTTP.Query.form(LithicContracts2.V1.Reports.Settlement.Details.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.Reports.Settlement.Details {
    public enum Request {}
}

extension LithicContracts2.V1.Reports.Settlement.Details.Request {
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

extension LithicContracts2.V1.Reports.Settlement.Details {
    public enum Reply {}
}

extension LithicContracts2.V1.Reports.Settlement.Details.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.SettlementDetail]
        public var hasMore: Bool

        public init(data: [Lithic.SettlementDetail], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
