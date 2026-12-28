public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts2.V1.Simulate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokenizations: Tokenizations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.Tokenizations.Request.Create) async throws(Lithic.Failure) -> Lithic.Tokenization
        }
    }
}

extension LithicContracts2.V1.Simulate.Tokenizations: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.Tokenizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/tokenizations"
        HTTP.Body.json(LithicContracts2.V1.Simulate.Tokenizations.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.Tokenizations {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.Tokenizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cvv: String
        public var expirationDate: String
        public var pan: String
        public var tokenizationSource: LithicContracts2.V1.Simulate.Tokenizations.Request.Create.TokenizationSource
        public var accountScore: Int64?
        public var deviceScore: Int64?
        public var entity: String?
        public var walletRecommendedDecision: LithicContracts2.V1.Simulate.Tokenizations.Request.Create.WalletRecommendedDecision?

        public init(
            cvv: String,
            expirationDate: String,
            pan: String,
            tokenizationSource: LithicContracts2.V1.Simulate.Tokenizations.Request.Create.TokenizationSource,
            accountScore: Int64? = nil,
            deviceScore: Int64? = nil,
            entity: String? = nil,
            walletRecommendedDecision: LithicContracts2.V1.Simulate.Tokenizations.Request.Create.WalletRecommendedDecision? = nil
        ) {
            self.cvv = cvv
            self.expirationDate = expirationDate
            self.pan = pan
            self.tokenizationSource = tokenizationSource
            self.accountScore = accountScore
            self.deviceScore = deviceScore
            self.entity = entity
            self.walletRecommendedDecision = walletRecommendedDecision
        }
    }
}

extension LithicContracts2.V1.Simulate.Tokenizations.Request.Create.TokenizationSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPLE_PAY": .applePay
            case "GOOGLE": .google
            case "SAMSUNG_PAY": .samsungPay
            case "MERCHANT": .merchant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "APPLE_PAY"
        case .google: "GOOGLE"
        case .samsungPay: "SAMSUNG_PAY"
        case .merchant: "MERCHANT"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.Tokenizations.Request.Create.WalletRecommendedDecision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            case "REQUIRE_ADDITIONAL_AUTHENTICATION": .requireAdditionalAuthentication
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .requireAdditionalAuthentication: "REQUIRE_ADDITIONAL_AUTHENTICATION"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.Tokenizations.Request.Create {
    public enum TokenizationSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case google
        case samsungPay
        case merchant
        case other(String)
    }
}

extension LithicContracts2.V1.Simulate.Tokenizations.Request.Create {
    public enum WalletRecommendedDecision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case requireAdditionalAuthentication
        case other(String)
    }
}

extension LithicContracts2.V1.Simulate.Tokenizations.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cvv": "hidden",
                "expirationDate": expirationDate as Any,
                "pan": "hidden",
                "tokenizationSource": tokenizationSource as Any,
                "accountScore": accountScore as Any,
                "deviceScore": deviceScore as Any,
                "entity": entity as Any,
                "walletRecommendedDecision": walletRecommendedDecision as Any,
            ],
            displayStyle: .struct
        )
    }
}
