public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalAchActionParameters: Hashable, Sendable, JSON.Coded {
        public var action: Lithic.AchAction
        public var conditions: [Lithic.ConditionalAchActionParameters.Conditions]

        public init(action: Lithic.AchAction, conditions: [Lithic.ConditionalAchActionParameters.Conditions]) {
            self.action = action
            self.conditions = conditions
        }
    }
}

extension Lithic.ConditionalAchActionParameters.Conditions.Attribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPANY_NAME": .companyName
            case "COMPANY_ID": .companyId
            case "TIMESTAMP": .timestamp
            case "TRANSACTION_AMOUNT": .transactionAmount
            case "SEC_CODE": .secCode
            case "MEMO": .memo
            case "RECIPIENT_NAME": .recipientName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .companyName: "COMPANY_NAME"
        case .companyId: "COMPANY_ID"
        case .timestamp: "TIMESTAMP"
        case .transactionAmount: "TRANSACTION_AMOUNT"
        case .secCode: "SEC_CODE"
        case .memo: "MEMO"
        case .recipientName: "RECIPIENT_NAME"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalAchActionParameters.Conditions.Operation {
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

extension Lithic.ConditionalAchActionParameters.Conditions {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case companyName
        case companyId
        case timestamp
        case transactionAmount
        case secCode
        case memo
        case recipientName
        case other(String)
    }
}

extension Lithic.ConditionalAchActionParameters.Conditions {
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

extension Lithic.ConditionalAchActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var attribute: Lithic.ConditionalAchActionParameters.Conditions.Attribute
        public var operation: Lithic.ConditionalAchActionParameters.Conditions.Operation
        public var value: Lithic.ConditionalValue

        public init(attribute: Lithic.ConditionalAchActionParameters.Conditions.Attribute, operation: Lithic.ConditionalAchActionParameters.Conditions.Operation, value: Lithic.ConditionalValue) {
            self.attribute = attribute
            self.operation = operation
            self.value = value
        }
    }
}
