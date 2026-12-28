public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts2.V1.TransactionMonitoring.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cards: Cards.Interface, Sendable {
        public protocol Interface {
            func list(caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> [Lithic.CaseCard]
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Cards: HTTP.Interface {}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Cards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cards"
    }
}
