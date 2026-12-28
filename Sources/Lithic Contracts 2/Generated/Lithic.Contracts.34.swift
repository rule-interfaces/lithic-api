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
    public struct Return: Return.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.Return.Request.Create) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.Return.Reply.Create
        }
    }
}

extension LithicContracts2.V1.Simulate.Return: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.Return.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/return"
        HTTP.Body.json(LithicContracts2.V1.Simulate.Return.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.Return {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.Return.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var descriptor: String
        public var pan: String
        public var billingCurrency: String?
        public var settlementCurrency: String?

        public init(amount: Int64, descriptor: String, pan: String, billingCurrency: String? = nil, settlementCurrency: String? = nil) {
            self.amount = amount
            self.descriptor = descriptor
            self.pan = pan
            self.billingCurrency = billingCurrency
            self.settlementCurrency = settlementCurrency
        }
    }
}

extension LithicContracts2.V1.Simulate.Return {
    public enum Reply {}
}

extension LithicContracts2.V1.Simulate.Return.Reply {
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

extension LithicContracts2.V1.Simulate.Return.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "amount": amount as Any,
                "descriptor": descriptor as Any,
                "pan": "hidden",
                "billingCurrency": billingCurrency as Any,
                "settlementCurrency": settlementCurrency as Any,
            ],
            displayStyle: .struct
        )
    }
}
