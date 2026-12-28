public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizationEvent: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var result: Lithic.TokenizationEvent.Result?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: Lithic.TokenizationEvent.TypeValue?
        public var tokenizationDeclineReasons: [Lithic.TokenizationEvent.TokenizationDeclineReasons]?
        public var tokenizationTfaReasons: [Lithic.TokenizationEvent.TokenizationTfaReasons]?
        public var ruleResults: [Lithic.TokenizationRuleResult]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            result: Lithic.TokenizationEvent.Result? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: Lithic.TokenizationEvent.TypeValue? = nil,
            tokenizationDeclineReasons: [Lithic.TokenizationEvent.TokenizationDeclineReasons]? = nil,
            tokenizationTfaReasons: [Lithic.TokenizationEvent.TokenizationTfaReasons]? = nil,
            ruleResults: [Lithic.TokenizationRuleResult]? = nil
        ) {
            self.createdAt = createdAt
            self.result = result
            self.token = token
            self.type = type
            self.tokenizationDeclineReasons = tokenizationDeclineReasons
            self.tokenizationTfaReasons = tokenizationTfaReasons
            self.ruleResults = ruleResults
        }
    }
}

extension Lithic.TokenizationEvent.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            case "NOTIFICATION_DELIVERED": .notificationDelivered
            case "REQUIRE_ADDITIONAL_AUTHENTICATION": .requireAdditionalAuthentication
            case "TOKEN_ACTIVATED": .tokenActivated
            case "TOKEN_CREATED": .tokenCreated
            case "TOKEN_DEACTIVATED": .tokenDeactivated
            case "TOKEN_DELETED_FROM_CONSUMER_APP": .tokenDeletedFromConsumerApp
            case "TOKEN_INACTIVE": .tokenInactive
            case "TOKEN_STATE_UNKNOWN": .tokenStateUnknown
            case "TOKEN_SUSPENDED": .tokenSuspended
            case "TOKEN_UPDATED": .tokenUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .notificationDelivered: "NOTIFICATION_DELIVERED"
        case .requireAdditionalAuthentication: "REQUIRE_ADDITIONAL_AUTHENTICATION"
        case .tokenActivated: "TOKEN_ACTIVATED"
        case .tokenCreated: "TOKEN_CREATED"
        case .tokenDeactivated: "TOKEN_DEACTIVATED"
        case .tokenDeletedFromConsumerApp: "TOKEN_DELETED_FROM_CONSUMER_APP"
        case .tokenInactive: "TOKEN_INACTIVE"
        case .tokenStateUnknown: "TOKEN_STATE_UNKNOWN"
        case .tokenSuspended: "TOKEN_SUSPENDED"
        case .tokenUpdated: "TOKEN_UPDATED"
        case .other(let value): value
        }
    }
}

extension Lithic.TokenizationEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOKENIZATION_2FA": .tokenization2Fa
            case "TOKENIZATION_AUTHORIZATION": .tokenizationAuthorization
            case "TOKENIZATION_DECISIONING": .tokenizationDecisioning
            case "TOKENIZATION_ELIGIBILITY_CHECK": .tokenizationEligibilityCheck
            case "TOKENIZATION_UPDATED": .tokenizationUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tokenization2Fa: "TOKENIZATION_2FA"
        case .tokenizationAuthorization: "TOKENIZATION_AUTHORIZATION"
        case .tokenizationDecisioning: "TOKENIZATION_DECISIONING"
        case .tokenizationEligibilityCheck: "TOKENIZATION_ELIGIBILITY_CHECK"
        case .tokenizationUpdated: "TOKENIZATION_UPDATED"
        case .other(let value): value
        }
    }
}

extension Lithic.TokenizationEvent.TokenizationDeclineReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT_SCORE_1": .accountScore1
            case "DEVICE_SCORE_1": .deviceScore1
            case "ALL_WALLET_DECLINE_REASONS_PRESENT": .allWalletDeclineReasonsPresent
            case "WALLET_RECOMMENDED_DECISION_RED": .walletRecommendedDecisionRed
            case "CVC_MISMATCH": .cvcMismatch
            case "CARD_EXPIRY_MONTH_MISMATCH": .cardExpiryMonthMismatch
            case "CARD_EXPIRY_YEAR_MISMATCH": .cardExpiryYearMismatch
            case "CARD_INVALID_STATE": .cardInvalidState
            case "CUSTOMER_RED_PATH": .customerRedPath
            case "INVALID_CUSTOMER_RESPONSE": .invalidCustomerResponse
            case "NETWORK_FAILURE": .networkFailure
            case "GENERIC_DECLINE": .genericDecline
            case "DIGITAL_CARD_ART_REQUIRED": .digitalCardArtRequired
            case "INVALID_PAN": .invalidPan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountScore1: "ACCOUNT_SCORE_1"
        case .deviceScore1: "DEVICE_SCORE_1"
        case .allWalletDeclineReasonsPresent: "ALL_WALLET_DECLINE_REASONS_PRESENT"
        case .walletRecommendedDecisionRed: "WALLET_RECOMMENDED_DECISION_RED"
        case .cvcMismatch: "CVC_MISMATCH"
        case .cardExpiryMonthMismatch: "CARD_EXPIRY_MONTH_MISMATCH"
        case .cardExpiryYearMismatch: "CARD_EXPIRY_YEAR_MISMATCH"
        case .cardInvalidState: "CARD_INVALID_STATE"
        case .customerRedPath: "CUSTOMER_RED_PATH"
        case .invalidCustomerResponse: "INVALID_CUSTOMER_RESPONSE"
        case .networkFailure: "NETWORK_FAILURE"
        case .genericDecline: "GENERIC_DECLINE"
        case .digitalCardArtRequired: "DIGITAL_CARD_ART_REQUIRED"
        case .invalidPan: "INVALID_PAN"
        case .other(let value): value
        }
    }
}

extension Lithic.TokenizationEvent.TokenizationTfaReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WALLET_RECOMMENDED_TFA": .walletRecommendedTfa
            case "SUSPICIOUS_ACTIVITY": .suspiciousActivity
            case "DEVICE_RECENTLY_LOST": .deviceRecentlyLost
            case "TOO_MANY_RECENT_ATTEMPTS": .tooManyRecentAttempts
            case "TOO_MANY_RECENT_TOKENS": .tooManyRecentTokens
            case "TOO_MANY_DIFFERENT_CARDHOLDERS": .tooManyDifferentCardholders
            case "OUTSIDE_HOME_TERRITORY": .outsideHomeTerritory
            case "HAS_SUSPENDED_TOKENS": .hasSuspendedTokens
            case "HIGH_RISK": .highRisk
            case "ACCOUNT_SCORE_LOW": .accountScoreLow
            case "DEVICE_SCORE_LOW": .deviceScoreLow
            case "CARD_STATE_TFA": .cardStateTfa
            case "HARDCODED_TFA": .hardcodedTfa
            case "CUSTOMER_RULE_TFA": .customerRuleTfa
            case "DEVICE_HOST_CARD_EMULATION": .deviceHostCardEmulation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .walletRecommendedTfa: "WALLET_RECOMMENDED_TFA"
        case .suspiciousActivity: "SUSPICIOUS_ACTIVITY"
        case .deviceRecentlyLost: "DEVICE_RECENTLY_LOST"
        case .tooManyRecentAttempts: "TOO_MANY_RECENT_ATTEMPTS"
        case .tooManyRecentTokens: "TOO_MANY_RECENT_TOKENS"
        case .tooManyDifferentCardholders: "TOO_MANY_DIFFERENT_CARDHOLDERS"
        case .outsideHomeTerritory: "OUTSIDE_HOME_TERRITORY"
        case .hasSuspendedTokens: "HAS_SUSPENDED_TOKENS"
        case .highRisk: "HIGH_RISK"
        case .accountScoreLow: "ACCOUNT_SCORE_LOW"
        case .deviceScoreLow: "DEVICE_SCORE_LOW"
        case .cardStateTfa: "CARD_STATE_TFA"
        case .hardcodedTfa: "HARDCODED_TFA"
        case .customerRuleTfa: "CUSTOMER_RULE_TFA"
        case .deviceHostCardEmulation: "DEVICE_HOST_CARD_EMULATION"
        case .other(let value): value
        }
    }
}

extension Lithic.TokenizationEvent {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case notificationDelivered
        case requireAdditionalAuthentication
        case tokenActivated
        case tokenCreated
        case tokenDeactivated
        case tokenDeletedFromConsumerApp
        case tokenInactive
        case tokenStateUnknown
        case tokenSuspended
        case tokenUpdated
        case other(String)
    }
}

extension Lithic.TokenizationEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tokenization2Fa
        case tokenizationAuthorization
        case tokenizationDecisioning
        case tokenizationEligibilityCheck
        case tokenizationUpdated
        case other(String)
    }
}

extension Lithic.TokenizationEvent {
    public enum TokenizationDeclineReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountScore1
        case deviceScore1
        case allWalletDeclineReasonsPresent
        case walletRecommendedDecisionRed
        case cvcMismatch
        case cardExpiryMonthMismatch
        case cardExpiryYearMismatch
        case cardInvalidState
        case customerRedPath
        case invalidCustomerResponse
        case networkFailure
        case genericDecline
        case digitalCardArtRequired
        case invalidPan
        case other(String)
    }
}

extension Lithic.TokenizationEvent {
    public enum TokenizationTfaReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case walletRecommendedTfa
        case suspiciousActivity
        case deviceRecentlyLost
        case tooManyRecentAttempts
        case tooManyRecentTokens
        case tooManyDifferentCardholders
        case outsideHomeTerritory
        case hasSuspendedTokens
        case highRisk
        case accountScoreLow
        case deviceScoreLow
        case cardStateTfa
        case hardcodedTfa
        case customerRuleTfa
        case deviceHostCardEmulation
        case other(String)
    }
}
