public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRule: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var state: Lithic.AuthRule.State
        public var programLevel: Bool
        public var cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var accountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var businessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var entities: Lithic.AuthRuleEntitiesResponse
        public var type: Lithic.AuthRule.TypeValue
        public var eventStream: Lithic.AuthRule.EventStream
        public var lithicManaged: Bool
        public var excludedCardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludedAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludedBusinessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var currentVersion: Lithic.AuthRule.CurrentVersion?
        public var draftVersion: Lithic.AuthRule.DraftVersion?
        public var name: String?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            state: Lithic.AuthRule.State,
            programLevel: Bool,
            cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            accountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            businessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            entities: Lithic.AuthRuleEntitiesResponse,
            type: Lithic.AuthRule.TypeValue,
            eventStream: Lithic.AuthRule.EventStream,
            lithicManaged: Bool,
            excludedCardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludedAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludedBusinessAccountTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            currentVersion: Lithic.AuthRule.CurrentVersion? = nil,
            draftVersion: Lithic.AuthRule.DraftVersion? = nil,
            name: String? = nil
        ) {
            self.token = token
            self.state = state
            self.programLevel = programLevel
            self.cardTokens = cardTokens
            self.accountTokens = accountTokens
            self.businessAccountTokens = businessAccountTokens
            self.entities = entities
            self.type = type
            self.eventStream = eventStream
            self.lithicManaged = lithicManaged
            self.excludedCardTokens = excludedCardTokens
            self.excludedAccountTokens = excludedAccountTokens
            self.excludedBusinessAccountTokens = excludedBusinessAccountTokens
            self.currentVersion = currentVersion
            self.draftVersion = draftVersion
            self.name = name
        }
    }
}

extension Lithic.AuthRule.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRule.TypeValue {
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

extension Lithic.AuthRule.DraftVersion.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SHADOWING": .shadowing
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .shadowing: "SHADOWING"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRule.DraftVersion {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case shadowing
        case error
        case other(String)
    }
}

extension Lithic.AuthRule.EventStream {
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

extension Lithic.AuthRule {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Lithic.AuthRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case velocityLimit
        case merchantLock
        case conditionalAction
        case typescriptCode
        case other
        case otherValue(String)
    }
}

extension Lithic.AuthRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentVersion: Hashable, Sendable, JSON.Coded {
        public var parameters: Lithic.AuthRuleParameters
        public var version: Int64

        public init(parameters: Lithic.AuthRuleParameters, version: Int64) {
            self.parameters = parameters
            self.version = version
        }
    }
}

extension Lithic.AuthRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DraftVersion: Hashable, Sendable, JSON.Coded {
        public var parameters: Lithic.AuthRuleParameters
        public var version: Int64
        public var state: Lithic.AuthRule.DraftVersion.State
        public var error: String?

        public init(parameters: Lithic.AuthRuleParameters, version: Int64, state: Lithic.AuthRule.DraftVersion.State, error: String? = nil) {
            self.parameters = parameters
            self.version = version
            self.state = state
            self.error = error
        }
    }
}

extension Lithic.AuthRule {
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
