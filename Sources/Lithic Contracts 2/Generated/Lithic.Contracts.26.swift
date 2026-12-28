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
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.Authorize.Request.Create) async throws(Lithic.Failure) -> LithicContracts2.V1.Simulate.Authorize.Reply.Create
        }
    }
}

extension LithicContracts2.V1.Simulate.Authorize: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.Authorize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/authorize"
        HTTP.Body.json(LithicContracts2.V1.Simulate.Authorize.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.Authorize {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.Authorize.Request {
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
        public var merchantAmount: Int64?
        public var merchantCurrency: String?
        public var partialApprovalCapable: Bool?
        public var pin: String?
        public var settlementCurrency: String?
        public var status: LithicContracts2.V1.Simulate.Authorize.Request.Create.Status?

        public init(
            amount: Int64,
            descriptor: String,
            pan: String,
            billingCurrency: String? = nil,
            mcc: String? = nil,
            merchantAcceptorId: String? = nil,
            merchantAcceptorCity: String? = nil,
            merchantAcceptorState: String? = nil,
            merchantAcceptorCountry: String? = nil,
            merchantAmount: Int64? = nil,
            merchantCurrency: String? = nil,
            partialApprovalCapable: Bool? = nil,
            pin: String? = nil,
            settlementCurrency: String? = nil,
            status: LithicContracts2.V1.Simulate.Authorize.Request.Create.Status? = nil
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
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.partialApprovalCapable = partialApprovalCapable
            self.pin = pin
            self.settlementCurrency = settlementCurrency
            self.status = status
        }
    }
}

extension LithicContracts2.V1.Simulate.Authorize {
    public enum Reply {}
}

extension LithicContracts2.V1.Simulate.Authorize.Reply {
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

extension LithicContracts2.V1.Simulate.Authorize.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION": .authorization
            case "BALANCE_INQUIRY": .balanceInquiry
            case "CREDIT_AUTHORIZATION": .creditAuthorization
            case "FINANCIAL_AUTHORIZATION": .financialAuthorization
            case "FINANCIAL_CREDIT_AUTHORIZATION": .financialCreditAuthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "AUTHORIZATION"
        case .balanceInquiry: "BALANCE_INQUIRY"
        case .creditAuthorization: "CREDIT_AUTHORIZATION"
        case .financialAuthorization: "FINANCIAL_AUTHORIZATION"
        case .financialCreditAuthorization: "FINANCIAL_CREDIT_AUTHORIZATION"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.Authorize.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case balanceInquiry
        case creditAuthorization
        case financialAuthorization
        case financialCreditAuthorization
        case other(String)
    }
}

extension LithicContracts2.V1.Simulate.Authorize.Request.Create: Swift.CustomReflectable {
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
                "merchantAmount": merchantAmount as Any,
                "merchantCurrency": merchantCurrency as Any,
                "partialApprovalCapable": partialApprovalCapable as Any,
                "pin": pin.map { _ in "hidden" } as Any,
                "settlementCurrency": settlementCurrency as Any,
                "status": status as Any,
            ],
            displayStyle: .struct
        )
    }
}
