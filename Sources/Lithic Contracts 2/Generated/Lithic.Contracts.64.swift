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
import JSON
import JSON_IETF_RFC_3339
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferLimits: TransferLimits.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts2.V1.TransferLimits.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.TransferLimitsResponse
        }
    }
}

extension LithicContracts2.V1.TransferLimits: HTTP.Interface {}

extension LithicContracts2.V1.TransferLimits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transfer_limits"
        HTTP.Query.form(LithicContracts2.V1.TransferLimits.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.TransferLimits {
    public enum Request {}
}

extension LithicContracts2.V1.TransferLimits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.date = date
        }
    }
}
