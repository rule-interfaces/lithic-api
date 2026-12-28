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
    public struct Void: Void.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.Void.Request.Create) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.Void.Reply.Create
        }
    }
}

extension LithicContracts2.V1.Simulate.Void: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.Void.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/void"
        HTTP.Body.json(LithicContracts2.V1.Simulate.Void.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.Void {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.Void.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var amount: Int64?
        public var type: LithicContracts2.V1.Simulate.Void.Request.Create.TypeValue?

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, amount: Int64? = nil, type: LithicContracts2.V1.Simulate.Void.Request.Create.TypeValue? = nil) {
            self.token = token
            self.amount = amount
            self.type = type
        }
    }
}

extension LithicContracts2.V1.Simulate.Void {
    public enum Reply {}
}

extension LithicContracts2.V1.Simulate.Void.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var debuggingRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(debuggingRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.debuggingRequestId = debuggingRequestId
        }
    }
}

extension LithicContracts2.V1.Simulate.Void.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION_EXPIRY": .authorizationExpiry
            case "AUTHORIZATION_REVERSAL": .authorizationReversal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationExpiry: "AUTHORIZATION_EXPIRY"
        case .authorizationReversal: "AUTHORIZATION_REVERSAL"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.Void.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationExpiry
        case authorizationReversal
        case other(String)
    }
}
