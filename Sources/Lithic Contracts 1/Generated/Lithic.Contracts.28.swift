public import Coder
import Form_IETF_RFC_4122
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

extension LithicContracts1.V1.Transactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnhancedCommercialData: EnhancedCommercialData.Interface, Sendable {
        public protocol Interface {
            func get(transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.EnhancedDataListResponse
        }
    }
}

extension LithicContracts1.V1.Transactions.EnhancedCommercialData: HTTP.Interface {}

extension LithicContracts1.V1.Transactions.EnhancedCommercialData.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "enhanced_commercial_data"
    }
}
