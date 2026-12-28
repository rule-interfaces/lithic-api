public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalTokenizationActionParameters: Hashable, Sendable, JSON.Coded {
        public var action: Lithic.TokenizationAction
        public var conditions: [Lithic.ConditionalTokenizationActionParameters.Conditions]

        public init(action: Lithic.TokenizationAction, conditions: [Lithic.ConditionalTokenizationActionParameters.Conditions]) {
            self.action = action
            self.conditions = conditions
        }
    }
}

extension Lithic.ConditionalTokenizationActionParameters.Conditions.Attribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIMESTAMP": .timestamp
            case "TOKENIZATION_CHANNEL": .tokenizationChannel
            case "TOKENIZATION_SOURCE": .tokenizationSource
            case "TOKEN_REQUESTOR_NAME": .tokenRequestorName
            case "WALLET_ACCOUNT_SCORE": .walletAccountScore
            case "WALLET_DEVICE_SCORE": .walletDeviceScore
            case "WALLET_RECOMMENDED_DECISION": .walletRecommendedDecision
            case "WALLET_RECOMMENDATION_REASONS": .walletRecommendationReasons
            case "TOKEN_REQUESTOR_ID": .tokenRequestorId
            case "WALLET_TOKEN_STATUS": .walletTokenStatus
            case "CARD_STATE": .cardState
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timestamp: "TIMESTAMP"
        case .tokenizationChannel: "TOKENIZATION_CHANNEL"
        case .tokenizationSource: "TOKENIZATION_SOURCE"
        case .tokenRequestorName: "TOKEN_REQUESTOR_NAME"
        case .walletAccountScore: "WALLET_ACCOUNT_SCORE"
        case .walletDeviceScore: "WALLET_DEVICE_SCORE"
        case .walletRecommendedDecision: "WALLET_RECOMMENDED_DECISION"
        case .walletRecommendationReasons: "WALLET_RECOMMENDATION_REASONS"
        case .tokenRequestorId: "TOKEN_REQUESTOR_ID"
        case .walletTokenStatus: "WALLET_TOKEN_STATUS"
        case .cardState: "CARD_STATE"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalTokenizationActionParameters.Conditions.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IS_ONE_OF": .isOneOf
            case "IS_NOT_ONE_OF": .isNotOneOf
            case "MATCHES": .matches
            case "DOES_NOT_MATCH": .doesNotMatch
            case "IS_EQUAL_TO": .isEqualTo
            case "IS_NOT_EQUAL_TO": .isNotEqualTo
            case "IS_GREATER_THAN": .isGreaterThan
            case "IS_GREATER_THAN_OR_EQUAL_TO": .isGreaterThanOrEqualTo
            case "IS_LESS_THAN": .isLessThan
            case "IS_LESS_THAN_OR_EQUAL_TO": .isLessThanOrEqualTo
            case "IS_AFTER": .isAfter
            case "IS_BEFORE": .isBefore
            case "CONTAINS_ANY": .containsAny
            case "CONTAINS_ALL": .containsAll
            case "CONTAINS_NONE": .containsNone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .isOneOf: "IS_ONE_OF"
        case .isNotOneOf: "IS_NOT_ONE_OF"
        case .matches: "MATCHES"
        case .doesNotMatch: "DOES_NOT_MATCH"
        case .isEqualTo: "IS_EQUAL_TO"
        case .isNotEqualTo: "IS_NOT_EQUAL_TO"
        case .isGreaterThan: "IS_GREATER_THAN"
        case .isGreaterThanOrEqualTo: "IS_GREATER_THAN_OR_EQUAL_TO"
        case .isLessThan: "IS_LESS_THAN"
        case .isLessThanOrEqualTo: "IS_LESS_THAN_OR_EQUAL_TO"
        case .isAfter: "IS_AFTER"
        case .isBefore: "IS_BEFORE"
        case .containsAny: "CONTAINS_ANY"
        case .containsAll: "CONTAINS_ALL"
        case .containsNone: "CONTAINS_NONE"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalTokenizationActionParameters.Conditions {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestamp
        case tokenizationChannel
        case tokenizationSource
        case tokenRequestorName
        case walletAccountScore
        case walletDeviceScore
        case walletRecommendedDecision
        case walletRecommendationReasons
        case tokenRequestorId
        case walletTokenStatus
        case cardState
        case other(String)
    }
}

extension Lithic.ConditionalTokenizationActionParameters.Conditions {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case isOneOf
        case isNotOneOf
        case matches
        case doesNotMatch
        case isEqualTo
        case isNotEqualTo
        case isGreaterThan
        case isGreaterThanOrEqualTo
        case isLessThan
        case isLessThanOrEqualTo
        case isAfter
        case isBefore
        case containsAny
        case containsAll
        case containsNone
        case other(String)
    }
}

extension Lithic.ConditionalTokenizationActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var attribute: Lithic.ConditionalTokenizationActionParameters.Conditions.Attribute
        public var operation: Lithic.ConditionalTokenizationActionParameters.Conditions.Operation
        public var value: Lithic.ConditionalValue

        public init(
            attribute: Lithic.ConditionalTokenizationActionParameters.Conditions.Attribute,
            operation: Lithic.ConditionalTokenizationActionParameters.Conditions.Operation,
            value: Lithic.ConditionalValue
        ) {
            self.attribute = attribute
            self.operation = operation
            self.value = value
        }
    }
}
