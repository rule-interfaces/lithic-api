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

extension LithicContracts.API.V2.AuthRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            func get(
                authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts.API.V2.AuthRules.Report.Request.GetQuery
            ) async throws(Lithic.Failure) -> Lithic.PerformanceReportV2
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Report: HTTP.Interface {}

extension LithicContracts.API.V2.AuthRules.Report.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "report"
        HTTP.Query.form(LithicContracts.API.V2.AuthRules.Report.Request.GetQuery.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Report {
    public enum Request {}
}

extension LithicContracts.API.V2.AuthRules.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(begin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.begin = begin
            self.end = end
        }
    }
}
