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
    public struct CreditAuthorizationAdvice: CreditAuthorizationAdvice.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Request.Create
            ) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Reply.Create
        }
    }
}

extension LithicContracts2.V1.Simulate.CreditAuthorizationAdvice: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/credit_authorization_advice"
        HTTP.Body.json(LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.CreditAuthorizationAdvice {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var descriptor: String
        public var pan: String
        public var billingCurrency: String?
        public var mcc: String?
        public var merchantAcceptorId: String?
        public var merchantAcceptorCity: String?
        public var merchantAcceptorState: String?
        public var merchantAcceptorCountry: String?

        public init(
            amount: Int64,
            descriptor: String,
            pan: String,
            billingCurrency: String? = nil,
            mcc: String? = nil,
            merchantAcceptorId: String? = nil,
            merchantAcceptorCity: String? = nil,
            merchantAcceptorState: String? = nil,
            merchantAcceptorCountry: String? = nil
        ) {
            self.amount = amount
            self.descriptor = descriptor
            self.pan = pan
            self.billingCurrency = billingCurrency
            self.mcc = mcc
            self.merchantAcceptorId = merchantAcceptorId
            self.merchantAcceptorCity = merchantAcceptorCity
            self.merchantAcceptorState = merchantAcceptorState
            self.merchantAcceptorCountry = merchantAcceptorCountry
        }
    }
}

extension LithicContracts2.V1.Simulate.CreditAuthorizationAdvice {
    public enum Reply {}
}

extension LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Reply {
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

extension LithicContracts2.V1.Simulate.CreditAuthorizationAdvice.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "amount": amount as Any,
                "descriptor": descriptor as Any,
                "pan": "hidden",
                "billingCurrency": billingCurrency as Any,
                "mcc": mcc as Any,
                "merchantAcceptorId": merchantAcceptorId as Any,
                "merchantAcceptorCity": merchantAcceptorCity as Any,
                "merchantAcceptorState": merchantAcceptorState as Any,
                "merchantAcceptorCountry": merchantAcceptorCountry as Any,
            ],
            displayStyle: .struct
        )
    }
}
