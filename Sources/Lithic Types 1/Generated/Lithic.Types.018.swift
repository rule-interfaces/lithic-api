public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudReportResponse: Hashable, Sendable, JSON.Coded {
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var fraudStatus: Lithic.FraudReportResponse.FraudStatus
        public var fraudType: Lithic.FraudReportResponse.FraudType?
        public var comment: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            fraudStatus: Lithic.FraudReportResponse.FraudStatus,
            fraudType: Lithic.FraudReportResponse.FraudType? = nil,
            comment: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.transactionToken = transactionToken
            self.fraudStatus = fraudStatus
            self.fraudType = fraudType
            self.comment = comment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Lithic.FraudReportResponse.FraudStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUSPECTED_FRAUD": .suspectedFraud
            case "FRAUDULENT": .fraudulent
            case "NOT_FRAUDULENT": .notFraudulent
            case "NO_REPORTED_FRAUD": .noReportedFraud
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suspectedFraud: "SUSPECTED_FRAUD"
        case .fraudulent: "FRAUDULENT"
        case .notFraudulent: "NOT_FRAUDULENT"
        case .noReportedFraud: "NO_REPORTED_FRAUD"
        case .other(let value): value
        }
    }
}

extension Lithic.FraudReportResponse.FraudType {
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

extension Lithic.FraudReportResponse {
    public enum FraudStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suspectedFraud
        case fraudulent
        case notFraudulent
        case noReportedFraud
        case other(String)
    }
}

extension Lithic.FraudReportResponse {
    public enum FraudType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstPartyFraud
        case accountTakeover
        case cardCompromised
        case identityTheft
        case cardholderManipulation
        case other(String)
    }
}
