public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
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

extension LithicContracts1.V1.Fraud {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func get(transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.FraudReportResponse
            func update(
                transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.Fraud.Transactions.Request.Update
            ) async throws(Lithic.Failure) -> Lithic.FraudReportResponse
        }
    }
}

extension LithicContracts1.V1.Fraud.Transactions: HTTP.Interface {}

extension LithicContracts1.V1.Fraud.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fraud/transactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.Fraud.Transactions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fraud/transactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts1.V1.Fraud.Transactions.Request.Update.self)
    }
}

extension LithicContracts1.V1.Fraud.Transactions {
    public enum Request {}
}

extension LithicContracts1.V1.Fraud.Transactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var fraudStatus: LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudStatus
        public var fraudType: LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudType?
        public var comment: String?

        public init(
            fraudStatus: LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudStatus,
            fraudType: LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudType? = nil,
            comment: String? = nil
        ) {
            self.fraudStatus = fraudStatus
            self.fraudType = fraudType
            self.comment = comment
        }
    }
}

extension LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUSPECTED_FRAUD": .suspectedFraud
            case "FRAUDULENT": .fraudulent
            case "NOT_FRAUDULENT": .notFraudulent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suspectedFraud: "SUSPECTED_FRAUD"
        case .fraudulent: "FRAUDULENT"
        case .notFraudulent: "NOT_FRAUDULENT"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Fraud.Transactions.Request.Update.FraudType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIRST_PARTY_FRAUD": .firstPartyFraud
            case "ACCOUNT_TAKEOVER": .accountTakeover
            case "CARD_COMPROMISED": .cardCompromised
            case "IDENTITY_THEFT": .identityTheft
            case "CARDHOLDER_MANIPULATION": .cardholderManipulation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstPartyFraud: "FIRST_PARTY_FRAUD"
        case .accountTakeover: "ACCOUNT_TAKEOVER"
        case .cardCompromised: "CARD_COMPROMISED"
        case .identityTheft: "IDENTITY_THEFT"
        case .cardholderManipulation: "CARDHOLDER_MANIPULATION"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.Fraud.Transactions.Request.Update {
    public enum FraudStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suspectedFraud
        case fraudulent
        case notFraudulent
        case other(String)
    }
}

extension LithicContracts1.V1.Fraud.Transactions.Request.Update {
    public enum FraudType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstPartyFraud
        case accountTakeover
        case cardCompromised
        case identityTheft
        case cardholderManipulation
        case other(String)
    }
}
