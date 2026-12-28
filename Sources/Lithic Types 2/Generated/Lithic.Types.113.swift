public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalAchPaymentUpdateActionParameters: Hashable, Sendable, JSON.Coded {
        public var action: Lithic.AchPaymentUpdateAction
        public var conditions: [Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions]

        public init(action: Lithic.AchPaymentUpdateAction, conditions: [Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions]) {
            self.action = action
            self.conditions = conditions
        }
    }
}

extension Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions.Attribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRANSACTION_AMOUNT": .transactionAmount
            case "SEC_CODE": .secCode
            case "RETURN_REASON_CODE": .returnReasonCode
            case "ACCOUNT_AGE": .accountAge
            case "EXTERNAL_BANK_ACCOUNT_AGE": .externalBankAccountAge
            case "EXTERNAL_BANK_ACCOUNT_VERIFICATION_METHOD": .externalBankAccountVerificationMethod
            case "EXTERNAL_BANK_ACCOUNT_VERIFICATION_STATE": .externalBankAccountVerificationState
            case "EXTERNAL_BANK_ACCOUNT_OWNER_TYPE": .externalBankAccountOwnerType
            case "ACH_EVENT_TYPE": .achEventType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transactionAmount: "TRANSACTION_AMOUNT"
        case .secCode: "SEC_CODE"
        case .returnReasonCode: "RETURN_REASON_CODE"
        case .accountAge: "ACCOUNT_AGE"
        case .externalBankAccountAge: "EXTERNAL_BANK_ACCOUNT_AGE"
        case .externalBankAccountVerificationMethod: "EXTERNAL_BANK_ACCOUNT_VERIFICATION_METHOD"
        case .externalBankAccountVerificationState: "EXTERNAL_BANK_ACCOUNT_VERIFICATION_STATE"
        case .externalBankAccountOwnerType: "EXTERNAL_BANK_ACCOUNT_OWNER_TYPE"
        case .achEventType: "ACH_EVENT_TYPE"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions.Operation {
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

extension Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transactionAmount
        case secCode
        case returnReasonCode
        case accountAge
        case externalBankAccountAge
        case externalBankAccountVerificationMethod
        case externalBankAccountVerificationState
        case externalBankAccountOwnerType
        case achEventType
        case other(String)
    }
}

extension Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions {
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

extension Lithic.ConditionalAchPaymentUpdateActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var attribute: Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions.Attribute
        public var operation: Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions.Operation
        public var value: Lithic.ConditionalValue

        public init(
            attribute: Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions.Attribute,
            operation: Lithic.ConditionalAchPaymentUpdateActionParameters.Conditions.Operation,
            value: Lithic.ConditionalValue
        ) {
            self.attribute = attribute
            self.operation = operation
            self.value = value
        }
    }
}
