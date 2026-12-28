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
    public struct AuthorizationAdvice: AuthorizationAdvice.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.AuthorizationAdvice.Request.Create) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.AuthorizationAdvice.Reply.Create
        }
    }
}

extension LithicContracts2.V1.Simulate.AuthorizationAdvice: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.AuthorizationAdvice.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/authorization_advice"
        HTTP.Body.json(LithicContracts2.V1.Simulate.AuthorizationAdvice.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.AuthorizationAdvice {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.AuthorizationAdvice.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(amount: Int64, token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.amount = amount
            self.token = token
        }
    }
}

extension LithicContracts2.V1.Simulate.AuthorizationAdvice {
    public enum Reply {}
}

extension LithicContracts2.V1.Simulate.AuthorizationAdvice.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var debuggingRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(debuggingRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.debuggingRequestId = debuggingRequestId
            self.token = token
        }
    }
}
