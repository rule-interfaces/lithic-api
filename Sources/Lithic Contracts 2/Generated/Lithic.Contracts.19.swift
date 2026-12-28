public import Coder
import Form_IETF_RFC_3339
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts2.V1.Reports.Settlement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) async throws(Lithic.Failure) -> Lithic.SettlementReport
        }
    }
}

extension LithicContracts2.V1.Reports.Settlement.Summary: HTTP.Interface {}

extension LithicContracts2.V1.Reports.Settlement.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reports/settlement/summary"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.self)
    }
}
