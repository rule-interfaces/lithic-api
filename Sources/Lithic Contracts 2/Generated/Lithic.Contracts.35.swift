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

extension LithicContracts2.V1.Simulate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReturnReversal: ReturnReversal.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.ReturnReversal.Request.Create) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.ReturnReversal.Reply.Create
        }
    }
}

extension LithicContracts2.V1.Simulate.ReturnReversal: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.ReturnReversal.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/return_reversal"
        HTTP.Body.json(LithicContracts2.V1.Simulate.ReturnReversal.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.ReturnReversal {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.ReturnReversal.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.token = token
        }
    }
}

extension LithicContracts2.V1.Simulate.ReturnReversal {
    public enum Reply {}
}

extension LithicContracts2.V1.Simulate.ReturnReversal.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var debuggingRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(debuggingRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.debuggingRequestId = debuggingRequestId
        }
    }
}
