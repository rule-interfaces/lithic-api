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

extension LithicContracts2.V1.ThreeDsAuthentication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create) async throws(Lithic.Failure) -> LithicContracts2.V1.ThreeDsAuthentication.Simulate.Reply.Create
        }
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate: HTTP.Interface {}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/three_ds_authentication/simulate"
        HTTP.Body.json(LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.self)
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate {
    public enum Request {}
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var merchant: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Merchant
        public var pan: String
        public var transaction: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Transaction
        public var cardExpiryCheck: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.CardExpiryCheck?

        public init(
            merchant: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Merchant,
            pan: String,
            transaction: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.Transaction,
            cardExpiryCheck: LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.CardExpiryCheck? = nil
        ) {
            self.merchant = merchant
            self.pan = pan
            self.transaction = transaction
            self.cardExpiryCheck = cardExpiryCheck
        }
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate {
    public enum Reply {}
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.token = token
        }
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create.CardExpiryCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MATCH": .match
            case "MISMATCH": .mismatch
            case "NOT_PRESENT": .notPresent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "MATCH"
        case .mismatch: "MISMATCH"
        case .notPresent: "NOT_PRESENT"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var id: String
        public var mcc: String
        public var name: String

        public init(country: String, id: String, mcc: String, name: String) {
            self.country = country
            self.id = id
            self.mcc = mcc
            self.name = name
        }
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: String

        public init(amount: Int64, currency: String) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create {
    public enum CardExpiryCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case mismatch
        case notPresent
        case other(String)
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication.Simulate.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "merchant": merchant as Any,
                "pan": "hidden",
                "transaction": transaction as Any,
                "cardExpiryCheck": cardExpiryCheck as Any,
            ],
            displayStyle: .struct
        )
    }
}
