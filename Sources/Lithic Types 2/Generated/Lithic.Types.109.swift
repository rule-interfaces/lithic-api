public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalAuthorizationActionParameters: Hashable, Sendable, JSON.Coded {
        public var action: Lithic.ConditionalAuthorizationActionParameters.Action
        public var conditions: [Lithic.ConditionalAuthorizationActionParameters.Conditions]

        public init(action: Lithic.ConditionalAuthorizationActionParameters.Action, conditions: [Lithic.ConditionalAuthorizationActionParameters.Conditions]) {
            self.action = action
            self.conditions = conditions
        }
    }
}

extension Lithic.ConditionalAuthorizationActionParameters.Action.Choice {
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

extension Lithic.ConditionalAuthorizationActionParameters.Action {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("HOLD_ADJUSTMENT") { return .holdAdjustmentAction(try Lithic.HoldAdjustmentAction.coder.parse(json: json)) }
                if json.isString && [.string("DECLINE"), .string("CHALLENGE")].contains(json) {
                    return .choice(try Lithic.ConditionalAuthorizationActionParameters.Action.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Lithic.ConditionalAuthorizationActionParameters.Action.Choice.coder.json(value)
                case .holdAdjustmentAction(let value): try Lithic.HoldAdjustmentAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.ConditionalAuthorizationActionParameters.Action {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decline
        case challenge
        case other(String)
    }
}

extension Lithic.ConditionalAuthorizationActionParameters.Conditions.Attribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MCC": .mcc
            case "COUNTRY": .country
            case "CURRENCY": .currency
            case "MERCHANT_ID": .merchantId
            case "DESCRIPTOR": .descriptor
            case "LIABILITY_SHIFT": .liabilityShift
            case "PAN_ENTRY_MODE": .panEntryMode
            case "TRANSACTION_AMOUNT": .transactionAmount
            case "CASH_AMOUNT": .cashAmount
            case "AMOUNT_CERTAINTY": .amountCertainty
            case "RISK_SCORE": .riskScore
            case "CARD_TRANSACTION_COUNT_15M": .cardTransactionCount15M
            case "CARD_TRANSACTION_COUNT_1H": .cardTransactionCount1H
            case "CARD_TRANSACTION_COUNT_24H": .cardTransactionCount24H
            case "CARD_DECLINE_COUNT_15M": .cardDeclineCount15M
            case "CARD_DECLINE_COUNT_1H": .cardDeclineCount1H
            case "CARD_DECLINE_COUNT_24H": .cardDeclineCount24H
            case "CARD_STATE": .cardState
            case "CARD_TYPE": .cardType
            case "CARD_PROGRAM_FAMILY": .cardProgramFamily
            case "PIN_ENTERED": .pinEntered
            case "PIN_STATUS": .pinStatus
            case "WALLET_TYPE": .walletType
            case "TRANSACTION_INITIATOR": .transactionInitiator
            case "ADDRESS_MATCH": .addressMatch
            case "SERVICE_LOCATION_STATE": .serviceLocationState
            case "SERVICE_LOCATION_POSTAL_CODE": .serviceLocationPostalCode
            case "CARD_AGE": .cardAge
            case "IS_DOMESTIC": .isDomestic
            case "ACCOUNT_AGE": .accountAge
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
        case .liabilityShift: "LIABILITY_SHIFT"
        case .panEntryMode: "PAN_ENTRY_MODE"
        case .transactionAmount: "TRANSACTION_AMOUNT"
        case .cashAmount: "CASH_AMOUNT"
        case .amountCertainty: "AMOUNT_CERTAINTY"
        case .riskScore: "RISK_SCORE"
        case .cardTransactionCount15M: "CARD_TRANSACTION_COUNT_15M"
        case .cardTransactionCount1H: "CARD_TRANSACTION_COUNT_1H"
        case .cardTransactionCount24H: "CARD_TRANSACTION_COUNT_24H"
        case .cardDeclineCount15M: "CARD_DECLINE_COUNT_15M"
        case .cardDeclineCount1H: "CARD_DECLINE_COUNT_1H"
        case .cardDeclineCount24H: "CARD_DECLINE_COUNT_24H"
        case .cardState: "CARD_STATE"
        case .cardType: "CARD_TYPE"
        case .cardProgramFamily: "CARD_PROGRAM_FAMILY"
        case .pinEntered: "PIN_ENTERED"
        case .pinStatus: "PIN_STATUS"
        case .walletType: "WALLET_TYPE"
        case .transactionInitiator: "TRANSACTION_INITIATOR"
        case .addressMatch: "ADDRESS_MATCH"
        case .serviceLocationState: "SERVICE_LOCATION_STATE"
        case .serviceLocationPostalCode: "SERVICE_LOCATION_POSTAL_CODE"
        case .cardAge: "CARD_AGE"
        case .isDomestic: "IS_DOMESTIC"
        case .accountAge: "ACCOUNT_AGE"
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

extension Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ACCOUNT": .account
            case "BUSINESS_ACCOUNT": .businessAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .account: "ACCOUNT"
        case .businessAccount: "BUSINESS_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Interval {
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

extension Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Unit {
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

extension Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case account
        case businessAccount
        case other(String)
    }
}

extension Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lifetime
        case _7D
        case _30D
        case _90D
        case other(String)
    }
}

extension Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mph
        case kph
        case miles
        case kilometers
        case other(String)
    }
}

extension Lithic.ConditionalAuthorizationActionParameters.Conditions.Operation {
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

extension Lithic.ConditionalAuthorizationActionParameters.Conditions {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mcc
        case country
        case currency
        case merchantId
        case descriptor
        case liabilityShift
        case panEntryMode
        case transactionAmount
        case cashAmount
        case amountCertainty
        case riskScore
        case cardTransactionCount15M
        case cardTransactionCount1H
        case cardTransactionCount24H
        case cardDeclineCount15M
        case cardDeclineCount1H
        case cardDeclineCount24H
        case cardState
        case cardType
        case cardProgramFamily
        case pinEntered
        case pinStatus
        case walletType
        case transactionInitiator
        case addressMatch
        case serviceLocationState
        case serviceLocationPostalCode
        case cardAge
        case isDomestic
        case accountAge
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

extension Lithic.ConditionalAuthorizationActionParameters.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var scope: Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Scope?
        public var interval: Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Interval?
        public var unit: Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Unit?

        public init(
            scope: Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Scope? = nil,
            interval: Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Interval? = nil,
            unit: Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters.Unit? = nil
        ) {
            self.scope = scope
            self.interval = interval
            self.unit = unit
        }
    }
}

extension Lithic.ConditionalAuthorizationActionParameters.Conditions {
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

extension Lithic.ConditionalAuthorizationActionParameters {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case choice(Lithic.ConditionalAuthorizationActionParameters.Action.Choice)
        indirect case holdAdjustmentAction(Lithic.HoldAdjustmentAction)
        case other(JSON)
    }
}

extension Lithic.ConditionalAuthorizationActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var attribute: Lithic.ConditionalAuthorizationActionParameters.Conditions.Attribute
        public var operation: Lithic.ConditionalAuthorizationActionParameters.Conditions.Operation
        public var value: Lithic.ConditionalValue
        public var parameters: Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters?

        public init(
            attribute: Lithic.ConditionalAuthorizationActionParameters.Conditions.Attribute,
            operation: Lithic.ConditionalAuthorizationActionParameters.Conditions.Operation,
            value: Lithic.ConditionalValue,
            parameters: Lithic.ConditionalAuthorizationActionParameters.Conditions.Parameters? = nil
        ) {
            self.attribute = attribute
            self.operation = operation
            self.value = value
            self.parameters = parameters
        }
    }
}
