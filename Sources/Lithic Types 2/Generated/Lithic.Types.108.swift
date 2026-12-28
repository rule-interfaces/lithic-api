public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditional3DsActionParameters: Hashable, Sendable, JSON.Coded {
        public var action: Lithic.Conditional3DsActionParameters.Action
        public var conditions: [Lithic.Conditional3DsActionParameters.Conditions]

        public init(action: Lithic.Conditional3DsActionParameters.Action, conditions: [Lithic.Conditional3DsActionParameters.Conditions]) {
            self.action = action
            self.conditions = conditions
        }
    }
}

extension Lithic.Conditional3DsActionParameters.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECLINE": .decline
            case "CHALLENGE": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decline: "DECLINE"
        case .challenge: "CHALLENGE"
        case .other(let value): value
        }
    }
}

extension Lithic.Conditional3DsActionParameters.Conditions.Attribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MCC": .mcc
            case "COUNTRY": .country
            case "CURRENCY": .currency
            case "MERCHANT_ID": .merchantId
            case "DESCRIPTOR": .descriptor
            case "TRANSACTION_AMOUNT": .transactionAmount
            case "RISK_SCORE": .riskScore
            case "MESSAGE_CATEGORY": .messageCategory
            case "ADDRESS_MATCH": .addressMatch
            case "CARD_STATE": .cardState
            case "CARD_TYPE": .cardType
            case "CARD_PROGRAM_FAMILY": .cardProgramFamily
            case "PIN_STATUS": .pinStatus
            case "CARD_AGE": .cardAge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mcc: "MCC"
        case .country: "COUNTRY"
        case .currency: "CURRENCY"
        case .merchantId: "MERCHANT_ID"
        case .descriptor: "DESCRIPTOR"
        case .transactionAmount: "TRANSACTION_AMOUNT"
        case .riskScore: "RISK_SCORE"
        case .messageCategory: "MESSAGE_CATEGORY"
        case .addressMatch: "ADDRESS_MATCH"
        case .cardState: "CARD_STATE"
        case .cardType: "CARD_TYPE"
        case .cardProgramFamily: "CARD_PROGRAM_FAMILY"
        case .pinStatus: "PIN_STATUS"
        case .cardAge: "CARD_AGE"
        case .other(let value): value
        }
    }
}

extension Lithic.Conditional3DsActionParameters.Conditions.Operation {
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

extension Lithic.Conditional3DsActionParameters.Conditions {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mcc
        case country
        case currency
        case merchantId
        case descriptor
        case transactionAmount
        case riskScore
        case messageCategory
        case addressMatch
        case cardState
        case cardType
        case cardProgramFamily
        case pinStatus
        case cardAge
        case other(String)
    }
}

extension Lithic.Conditional3DsActionParameters.Conditions {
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

extension Lithic.Conditional3DsActionParameters {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decline
        case challenge
        case other(String)
    }
}

extension Lithic.Conditional3DsActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var attribute: Lithic.Conditional3DsActionParameters.Conditions.Attribute
        public var operation: Lithic.Conditional3DsActionParameters.Conditions.Operation
        public var value: Lithic.ConditionalValue

        public init(attribute: Lithic.Conditional3DsActionParameters.Conditions.Attribute, operation: Lithic.Conditional3DsActionParameters.Conditions.Operation, value: Lithic.ConditionalValue) {
            self.attribute = attribute
            self.operation = operation
            self.value = value
        }
    }
}
