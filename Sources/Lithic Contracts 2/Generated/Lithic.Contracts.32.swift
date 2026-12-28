public import Coder
public import HTTP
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

extension LithicContracts2.V1.Simulate.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Return: Return.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.Payments.Return.Request.Create) async throws(Lithic.Failure) -> Lithic.SimulatePaymentResponse
        }
    }
}

extension LithicContracts2.V1.Simulate.Payments.Return: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.Payments.Return.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/payments/return"
        HTTP.Body.json(LithicContracts2.V1.Simulate.Payments.Return.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.Payments.Return {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.Payments.Return.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var returnReasonCode: String?

        public init(paymentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, returnReasonCode: String? = nil) {
            self.paymentToken = paymentToken
            self.returnReasonCode = returnReasonCode
        }
    }
}
