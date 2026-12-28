public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    public enum CreateAuthRuleRequest: Hashable, Sendable, JSON.Coded {
        indirect case rule(Lithic.CreateAuthRuleRequest.Rule)
        indirect case accountLevelRule(Lithic.CreateAuthRuleRequest.AccountLevelRule)
        indirect case cardLevelRule(Lithic.CreateAuthRuleRequest.CardLevelRule)
        indirect case programLevelRule(Lithic.CreateAuthRuleRequest.ProgramLevelRule)
        case other(JSON)
    }
}

extension Lithic.CreateAuthRuleRequest.Rule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VELOCITY_LIMIT": .velocityLimit
            case "MERCHANT_LOCK": .merchantLock
            case "CONDITIONAL_ACTION": .conditionalAction
            case "TYPESCRIPT_CODE": .typescriptCode
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .velocityLimit: "VELOCITY_LIMIT"
        case .merchantLock: "MERCHANT_LOCK"
        case .conditionalAction: "CONDITIONAL_ACTION"
        case .typescriptCode: "TYPESCRIPT_CODE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.CreateAuthRuleRequest.Rule.EventStream {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION": .authorization
            case "THREE_DS_AUTHENTICATION": .threeDsAuthentication
            case "TOKENIZATION": .tokenization
            case "ACH_CREDIT_RECEIPT": .achCreditReceipt
            case "ACH_DEBIT_RECEIPT": .achDebitReceipt
            case "CARD_TRANSACTION_UPDATE": .cardTransactionUpdate
            case "ACH_PAYMENT_UPDATE": .achPaymentUpdate
            case "ASA_FALLBACK_AUTHORIZATION": .asaFallbackAuthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "AUTHORIZATION"
        case .threeDsAuthentication: "THREE_DS_AUTHENTICATION"
        case .tokenization: "TOKENIZATION"
        case .achCreditReceipt: "ACH_CREDIT_RECEIPT"
        case .achDebitReceipt: "ACH_DEBIT_RECEIPT"
        case .cardTransactionUpdate: "CARD_TRANSACTION_UPDATE"
        case .achPaymentUpdate: "ACH_PAYMENT_UPDATE"
        case .asaFallbackAuthorization: "ASA_FALLBACK_AUTHORIZATION"
        case .other(let value): value
        }
    }
}

extension Lithic.CreateAuthRuleRequest.Rule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case velocityLimit
        case merchantLock
        case conditionalAction
        case typescriptCode
        case other
        case otherValue(String)
    }
}

extension Lithic.CreateAuthRuleRequest.Rule {
    public enum EventStream: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case threeDsAuthentication
        case tokenization
        case achCreditReceipt
        case achDebitReceipt
        case cardTransactionUpdate
        case achPaymentUpdate
        case asaFallbackAuthorization
        case other(String)
    }
}

extension Lithic.CreateAuthRuleRequest.AccountLevelRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VELOCITY_LIMIT": .velocityLimit
            case "MERCHANT_LOCK": .merchantLock
            case "CONDITIONAL_ACTION": .conditionalAction
            case "TYPESCRIPT_CODE": .typescriptCode
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .velocityLimit: "VELOCITY_LIMIT"
        case .merchantLock: "MERCHANT_LOCK"
        case .conditionalAction: "CONDITIONAL_ACTION"
        case .typescriptCode: "TYPESCRIPT_CODE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.CreateAuthRuleRequest.AccountLevelRule.EventStream {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION": .authorization
            case "THREE_DS_AUTHENTICATION": .threeDsAuthentication
            case "TOKENIZATION": .tokenization
            case "ACH_CREDIT_RECEIPT": .achCreditReceipt
            case "ACH_DEBIT_RECEIPT": .achDebitReceipt
            case "CARD_TRANSACTION_UPDATE": .cardTransactionUpdate
            case "ACH_PAYMENT_UPDATE": .achPaymentUpdate
            case "ASA_FALLBACK_AUTHORIZATION": .asaFallbackAuthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "AUTHORIZATION"
        case .threeDsAuthentication: "THREE_DS_AUTHENTICATION"
        case .tokenization: "TOKENIZATION"
        case .achCreditReceipt: "ACH_CREDIT_RECEIPT"
        case .achDebitReceipt: "ACH_DEBIT_RECEIPT"
        case .cardTransactionUpdate: "CARD_TRANSACTION_UPDATE"
        case .achPaymentUpdate: "ACH_PAYMENT_UPDATE"
        case .asaFallbackAuthorization: "ASA_FALLBACK_AUTHORIZATION"
        case .other(let value): value
        }
    }
}

extension Lithic.CreateAuthRuleRequest.AccountLevelRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case velocityLimit
        case merchantLock
        case conditionalAction
        case typescriptCode
        case other
        case otherValue(String)
    }
}

extension Lithic.CreateAuthRuleRequest.AccountLevelRule {
    public enum EventStream: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case threeDsAuthentication
        case tokenization
        case achCreditReceipt
        case achDebitReceipt
        case cardTransactionUpdate
        case achPaymentUpdate
        case asaFallbackAuthorization
        case other(String)
    }
}

extension Lithic.CreateAuthRuleRequest.CardLevelRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VELOCITY_LIMIT": .velocityLimit
            case "MERCHANT_LOCK": .merchantLock
            case "CONDITIONAL_ACTION": .conditionalAction
            case "TYPESCRIPT_CODE": .typescriptCode
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .velocityLimit: "VELOCITY_LIMIT"
        case .merchantLock: "MERCHANT_LOCK"
        case .conditionalAction: "CONDITIONAL_ACTION"
        case .typescriptCode: "TYPESCRIPT_CODE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.CreateAuthRuleRequest.CardLevelRule.EventStream {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION": .authorization
            case "THREE_DS_AUTHENTICATION": .threeDsAuthentication
            case "TOKENIZATION": .tokenization
            case "ACH_CREDIT_RECEIPT": .achCreditReceipt
            case "ACH_DEBIT_RECEIPT": .achDebitReceipt
            case "CARD_TRANSACTION_UPDATE": .cardTransactionUpdate
            case "ACH_PAYMENT_UPDATE": .achPaymentUpdate
            case "ASA_FALLBACK_AUTHORIZATION": .asaFallbackAuthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "AUTHORIZATION"
        case .threeDsAuthentication: "THREE_DS_AUTHENTICATION"
        case .tokenization: "TOKENIZATION"
        case .achCreditReceipt: "ACH_CREDIT_RECEIPT"
        case .achDebitReceipt: "ACH_DEBIT_RECEIPT"
        case .cardTransactionUpdate: "CARD_TRANSACTION_UPDATE"
        case .achPaymentUpdate: "ACH_PAYMENT_UPDATE"
        case .asaFallbackAuthorization: "ASA_FALLBACK_AUTHORIZATION"
        case .other(let value): value
        }
    }
}

extension Lithic.CreateAuthRuleRequest.CardLevelRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case velocityLimit
        case merchantLock
        case conditionalAction
        case typescriptCode
        case other
        case otherValue(String)
    }
}

extension Lithic.CreateAuthRuleRequest.CardLevelRule {
    public enum EventStream: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case threeDsAuthentication
        case tokenization
        case achCreditReceipt
        case achDebitReceipt
        case cardTransactionUpdate
        case achPaymentUpdate
        case asaFallbackAuthorization
        case other(String)
    }
}

extension Lithic.CreateAuthRuleRequest.ProgramLevelRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VELOCITY_LIMIT": .velocityLimit
            case "MERCHANT_LOCK": .merchantLock
            case "CONDITIONAL_ACTION": .conditionalAction
            case "TYPESCRIPT_CODE": .typescriptCode
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .velocityLimit: "VELOCITY_LIMIT"
        case .merchantLock: "MERCHANT_LOCK"
        case .conditionalAction: "CONDITIONAL_ACTION"
        case .typescriptCode: "TYPESCRIPT_CODE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.CreateAuthRuleRequest.ProgramLevelRule.EventStream {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION": .authorization
            case "THREE_DS_AUTHENTICATION": .threeDsAuthentication
            case "TOKENIZATION": .tokenization
            case "ACH_CREDIT_RECEIPT": .achCreditReceipt
            case "ACH_DEBIT_RECEIPT": .achDebitReceipt
            case "CARD_TRANSACTION_UPDATE": .cardTransactionUpdate
            case "ACH_PAYMENT_UPDATE": .achPaymentUpdate
            case "ASA_FALLBACK_AUTHORIZATION": .asaFallbackAuthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "AUTHORIZATION"
        case .threeDsAuthentication: "THREE_DS_AUTHENTICATION"
        case .tokenization: "TOKENIZATION"
        case .achCreditReceipt: "ACH_CREDIT_RECEIPT"
        case .achDebitReceipt: "ACH_DEBIT_RECEIPT"
        case .cardTransactionUpdate: "CARD_TRANSACTION_UPDATE"
        case .achPaymentUpdate: "ACH_PAYMENT_UPDATE"
        case .asaFallbackAuthorization: "ASA_FALLBACK_AUTHORIZATION"
        case .other(let value): value
        }
    }
}

extension Lithic.CreateAuthRuleRequest.ProgramLevelRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case velocityLimit
        case merchantLock
        case conditionalAction
        case typescriptCode
        case other
        case otherValue(String)
    }
}

extension Lithic.CreateAuthRuleRequest.ProgramLevelRule {
    public enum EventStream: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case threeDsAuthentication
        case tokenization
        case achCreditReceipt
        case achDebitReceipt
        case cardTransactionUpdate
        case achPaymentUpdate
        case asaFallbackAuthorization
        case other(String)
    }
}

extension Lithic.CreateAuthRuleRequest {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Lithic.has(json, ["type", "parameters", "entities"]) { return .rule(try Lithic.CreateAuthRuleRequest.Rule.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["type", "parameters", "card_tokens"]) { return .cardLevelRule(try Lithic.CreateAuthRuleRequest.CardLevelRule.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["type", "parameters", "program_level"]) { return .programLevelRule(try Lithic.CreateAuthRuleRequest.ProgramLevelRule.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["type", "parameters"]) { return .accountLevelRule(try Lithic.CreateAuthRuleRequest.AccountLevelRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rule(let value): try Lithic.CreateAuthRuleRequest.Rule.coder.json(value)
                case .accountLevelRule(let value): try Lithic.CreateAuthRuleRequest.AccountLevelRule.coder.json(value)
                case .cardLevelRule(let value): try Lithic.CreateAuthRuleRequest.CardLevelRule.coder.json(value)
                case .programLevelRule(let value): try Lithic.CreateAuthRuleRequest.ProgramLevelRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.CreateAuthRuleRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var entities: Lithic.AuthRuleEntities
        public var type: Lithic.CreateAuthRuleRequest.Rule.TypeValue
        public var parameters: Lithic.AuthRuleParameters
        public var name: String?
        public var eventStream: Lithic.CreateAuthRuleRequest.Rule.EventStream?

        public init(
            entities: Lithic.AuthRuleEntities,
            type: Lithic.CreateAuthRuleRequest.Rule.TypeValue,
            parameters: Lithic.AuthRuleParameters,
            name: String? = nil,
            eventStream: Lithic.CreateAuthRuleRequest.Rule.EventStream? = nil
        ) {
            self.entities = entities
            self.type = type
            self.parameters = parameters
            self.name = name
            self.eventStream = eventStream
        }
    }
}

extension Lithic.CreateAuthRuleRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountLevelRule: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.CreateAuthRuleRequest.AccountLevelRule.TypeValue
        public var parameters: Lithic.AuthRuleParameters
        public var accountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var businessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var name: String?
        public var eventStream: Lithic.CreateAuthRuleRequest.AccountLevelRule.EventStream?

        public init(
            type: Lithic.CreateAuthRuleRequest.AccountLevelRule.TypeValue,
            parameters: Lithic.AuthRuleParameters,
            accountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            businessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            name: String? = nil,
            eventStream: Lithic.CreateAuthRuleRequest.AccountLevelRule.EventStream? = nil
        ) {
            self.type = type
            self.parameters = parameters
            self.accountTokens = accountTokens
            self.businessAccountTokens = businessAccountTokens
            self.name = name
            self.eventStream = eventStream
        }
    }
}

extension Lithic.CreateAuthRuleRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardLevelRule: Hashable, Sendable, JSON.Coded {
        public var cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var type: Lithic.CreateAuthRuleRequest.CardLevelRule.TypeValue
        public var parameters: Lithic.AuthRuleParameters
        public var name: String?
        public var eventStream: Lithic.CreateAuthRuleRequest.CardLevelRule.EventStream?

        public init(
            cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            type: Lithic.CreateAuthRuleRequest.CardLevelRule.TypeValue,
            parameters: Lithic.AuthRuleParameters,
            name: String? = nil,
            eventStream: Lithic.CreateAuthRuleRequest.CardLevelRule.EventStream? = nil
        ) {
            self.cardTokens = cardTokens
            self.type = type
            self.parameters = parameters
            self.name = name
            self.eventStream = eventStream
        }
    }
}

extension Lithic.CreateAuthRuleRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramLevelRule: Hashable, Sendable, JSON.Coded {
        public var programLevel: Bool
        public var type: Lithic.CreateAuthRuleRequest.ProgramLevelRule.TypeValue
        public var parameters: Lithic.AuthRuleParameters
        public var excludedCardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludedAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludedBusinessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var name: String?
        public var eventStream: Lithic.CreateAuthRuleRequest.ProgramLevelRule.EventStream?

        public init(
            programLevel: Bool,
            type: Lithic.CreateAuthRuleRequest.ProgramLevelRule.TypeValue,
            parameters: Lithic.AuthRuleParameters,
            excludedCardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludedAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludedBusinessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            name: String? = nil,
            eventStream: Lithic.CreateAuthRuleRequest.ProgramLevelRule.EventStream? = nil
        ) {
            self.programLevel = programLevel
            self.type = type
            self.parameters = parameters
            self.excludedCardTokens = excludedCardTokens
            self.excludedAccountTokens = excludedAccountTokens
            self.excludedBusinessAccountTokens = excludedBusinessAccountTokens
            self.name = name
            self.eventStream = eventStream
        }
    }
}
