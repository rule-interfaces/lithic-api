public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalCardTransactionUpdateActionParameters: Hashable, Sendable, JSON.Coded {
        public var action: Lithic.CardTransactionUpdateAction
        public var conditions: [Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions]

        public init(action: Lithic.CardTransactionUpdateAction, conditions: [Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions]) {
            self.action = action
            self.conditions = conditions
        }
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Attribute {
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
            case "TRANSACTION_STATUS": .transactionStatus
            case "LAST_EVENT_TYPE": .lastEventType
            case "LIABILITY_SHIFT": .liabilityShift
            case "PAN_ENTRY_MODE": .panEntryMode
            case "WALLET_TYPE": .walletType
            case "CARD_STATE": .cardState
            case "CARD_TYPE": .cardType
            case "PIN_STATUS": .pinStatus
            case "CARD_AGE": .cardAge
            case "ACCOUNT_AGE": .accountAge
            case "SPEND_VELOCITY_COUNT": .spendVelocityCount
            case "SPEND_VELOCITY_AMOUNT": .spendVelocityAmount
            case "AMOUNT_Z_SCORE": .amountZScore
            case "IS_NEW_COUNTRY": .isNewCountry
            case "IS_NEW_MCC": .isNewMcc
            case "IS_FIRST_TRANSACTION": .isFirstTransaction
            case "CONSECUTIVE_DECLINES": .consecutiveDeclines
            case "TIME_SINCE_LAST_TRANSACTION": .timeSinceLastTransaction
            case "DISTINCT_COUNTRY_COUNT": .distinctCountryCount
            case "IS_NEW_MERCHANT": .isNewMerchant
            case "THREE_DS_SUCCESS_RATE": .threeDsSuccessRate
            case "TRAVEL_SPEED": .travelSpeed
            case "DISTANCE_FROM_LAST_TRANSACTION": .distanceFromLastTransaction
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
        case .transactionStatus: "TRANSACTION_STATUS"
        case .lastEventType: "LAST_EVENT_TYPE"
        case .liabilityShift: "LIABILITY_SHIFT"
        case .panEntryMode: "PAN_ENTRY_MODE"
        case .walletType: "WALLET_TYPE"
        case .cardState: "CARD_STATE"
        case .cardType: "CARD_TYPE"
        case .pinStatus: "PIN_STATUS"
        case .cardAge: "CARD_AGE"
        case .accountAge: "ACCOUNT_AGE"
        case .spendVelocityCount: "SPEND_VELOCITY_COUNT"
        case .spendVelocityAmount: "SPEND_VELOCITY_AMOUNT"
        case .amountZScore: "AMOUNT_Z_SCORE"
        case .isNewCountry: "IS_NEW_COUNTRY"
        case .isNewMcc: "IS_NEW_MCC"
        case .isFirstTransaction: "IS_FIRST_TRANSACTION"
        case .consecutiveDeclines: "CONSECUTIVE_DECLINES"
        case .timeSinceLastTransaction: "TIME_SINCE_LAST_TRANSACTION"
        case .distinctCountryCount: "DISTINCT_COUNTRY_COUNT"
        case .isNewMerchant: "IS_NEW_MERCHANT"
        case .threeDsSuccessRate: "THREE_DS_SUCCESS_RATE"
        case .travelSpeed: "TRAVEL_SPEED"
        case .distanceFromLastTransaction: "DISTANCE_FROM_LAST_TRANSACTION"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ACCOUNT": .account
            case "GLOBAL": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .account: "ACCOUNT"
        case .global: "GLOBAL"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIFETIME": .lifetime
            case "7D": ._7D
            case "30D": ._30D
            case "90D": ._90D
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lifetime: "LIFETIME"
        case ._7D: "7D"
        case ._30D: "30D"
        case ._90D: "90D"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MPH": .mph
            case "KPH": .kph
            case "MILES": .miles
            case "KILOMETERS": .kilometers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mph: "MPH"
        case .kph: "KPH"
        case .miles: "MILES"
        case .kilometers: "KILOMETERS"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case account
        case global
        case other(String)
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lifetime
        case _7D
        case _30D
        case _90D
        case other(String)
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mph
        case kph
        case miles
        case kilometers
        case other(String)
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Operation {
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

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mcc
        case country
        case currency
        case merchantId
        case descriptor
        case transactionAmount
        case riskScore
        case transactionStatus
        case lastEventType
        case liabilityShift
        case panEntryMode
        case walletType
        case cardState
        case cardType
        case pinStatus
        case cardAge
        case accountAge
        case spendVelocityCount
        case spendVelocityAmount
        case amountZScore
        case isNewCountry
        case isNewMcc
        case isFirstTransaction
        case consecutiveDeclines
        case timeSinceLastTransaction
        case distinctCountryCount
        case isNewMerchant
        case threeDsSuccessRate
        case travelSpeed
        case distanceFromLastTransaction
        case other(String)
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var scope: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Scope?
        public var period: Lithic.VelocityLimitPeriod?
        public var filters: Lithic.SpendVelocityFilters?
        public var interval: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Interval?
        public var unit: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Unit?

        public init(
            scope: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Scope? = nil,
            period: Lithic.VelocityLimitPeriod? = nil,
            filters: Lithic.SpendVelocityFilters? = nil,
            interval: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Interval? = nil,
            unit: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters.Unit? = nil
        ) {
            self.scope = scope
            self.period = period
            self.filters = filters
            self.interval = interval
            self.unit = unit
        }
    }
}

extension Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions {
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

extension Lithic.ConditionalCardTransactionUpdateActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var attribute: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Attribute
        public var operation: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Operation
        public var value: Lithic.ConditionalValue
        public var parameters: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters?

        public init(
            attribute: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Attribute,
            operation: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Operation,
            value: Lithic.ConditionalValue,
            parameters: Lithic.ConditionalCardTransactionUpdateActionParameters.Conditions.Parameters? = nil
        ) {
            self.attribute = attribute
            self.operation = operation
            self.value = value
            self.parameters = parameters
        }
    }
}
