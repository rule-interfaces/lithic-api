public import JSON
public import JSON_Macros

extension Lithic {
    public enum TokenizationAction: Hashable, Sendable, JSON.Coded {
        indirect case declineActionTokenization(Lithic.TokenizationAction.DeclineActionTokenization)
        indirect case requireTfaAction(Lithic.TokenizationAction.RequireTfaAction)
        case other(JSON)
    }
}

extension Lithic.TokenizationAction.DeclineActionTokenization.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.TokenizationAction.DeclineActionTokenization.Reason {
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
        case .other(let value): value
        }
    }
}

extension Lithic.TokenizationAction.DeclineActionTokenization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decline = "DECLINE"
    }
}

extension Lithic.TokenizationAction.DeclineActionTokenization {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case other(String)
    }
}

extension Lithic.TokenizationAction.RequireTfaAction.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.TokenizationAction.RequireTfaAction.Reason {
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

extension Lithic.TokenizationAction.RequireTfaAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requireTfa = "REQUIRE_TFA"
    }
}

extension Lithic.TokenizationAction.RequireTfaAction {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Lithic.TokenizationAction {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("DECLINE") { return .declineActionTokenization(try Lithic.TokenizationAction.DeclineActionTokenization.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("REQUIRE_TFA") { return .requireTfaAction(try Lithic.TokenizationAction.RequireTfaAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .declineActionTokenization(let value): try Lithic.TokenizationAction.DeclineActionTokenization.coder.json(value)
                case .requireTfaAction(let value): try Lithic.TokenizationAction.RequireTfaAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.TokenizationAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeclineActionTokenization: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.TokenizationAction.DeclineActionTokenization.TypeValue
        public var reason: Lithic.TokenizationAction.DeclineActionTokenization.Reason?

        public init(reason: Lithic.TokenizationAction.DeclineActionTokenization.Reason? = nil) {
            self.reason = reason
            self.type = .decline
        }

        private init(type: Lithic.TokenizationAction.DeclineActionTokenization.TypeValue, reason: Lithic.TokenizationAction.DeclineActionTokenization.Reason?) {
            self.type = type
            self.reason = reason
        }
    }
}

extension Lithic.TokenizationAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequireTfaAction: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.TokenizationAction.RequireTfaAction.TypeValue
        public var reason: Lithic.TokenizationAction.RequireTfaAction.Reason?

        public init(reason: Lithic.TokenizationAction.RequireTfaAction.Reason? = nil) {
            self.reason = reason
            self.type = .requireTfa
        }

        private init(type: Lithic.TokenizationAction.RequireTfaAction.TypeValue, reason: Lithic.TokenizationAction.RequireTfaAction.Reason?) {
            self.type = type
            self.reason = reason
        }
    }
}
