public import JSON
public import JSON_Macros

extension Lithic {
    public enum ResultAuthorizationAction: Hashable, Sendable, JSON.Coded {
        indirect case declineActionAuthorization(Lithic.ResultAuthorizationAction.DeclineActionAuthorization)
        indirect case challengeActionAuthorization(Lithic.ResultAuthorizationAction.ChallengeActionAuthorization)
        case other(JSON)
    }
}

extension Lithic.ResultAuthorizationAction.DeclineActionAuthorization.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.ResultAuthorizationAction.DeclineActionAuthorization.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT_DAILY_SPEND_LIMIT_EXCEEDED": .accountDailySpendLimitExceeded
            case "ACCOUNT_DELINQUENT": .accountDelinquent
            case "ACCOUNT_INACTIVE": .accountInactive
            case "ACCOUNT_LIFETIME_SPEND_LIMIT_EXCEEDED": .accountLifetimeSpendLimitExceeded
            case "ACCOUNT_MONTHLY_SPEND_LIMIT_EXCEEDED": .accountMonthlySpendLimitExceeded
            case "ACCOUNT_PAUSED": .accountPaused
            case "ACCOUNT_UNDER_REVIEW": .accountUnderReview
            case "ADDRESS_INCORRECT": .addressIncorrect
            case "APPROVED": .approved
            case "AUTH_RULE_ALLOWED_COUNTRY": .authRuleAllowedCountry
            case "AUTH_RULE_ALLOWED_MCC": .authRuleAllowedMcc
            case "AUTH_RULE_BLOCKED_COUNTRY": .authRuleBlockedCountry
            case "AUTH_RULE_BLOCKED_MCC": .authRuleBlockedMcc
            case "AUTH_RULE": .authRule
            case "CARD_CLOSED": .cardClosed
            case "CARD_CRYPTOGRAM_VALIDATION_FAILURE": .cardCryptogramValidationFailure
            case "CARD_EXPIRED": .cardExpired
            case "CARD_EXPIRY_DATE_INCORRECT": .cardExpiryDateIncorrect
            case "CARD_INVALID": .cardInvalid
            case "CARD_NOT_ACTIVATED": .cardNotActivated
            case "CARD_PAUSED": .cardPaused
            case "CARD_PIN_INCORRECT": .cardPinIncorrect
            case "CARD_RESTRICTED": .cardRestricted
            case "CARD_SECURITY_CODE_INCORRECT": .cardSecurityCodeIncorrect
            case "CARD_SPEND_LIMIT_EXCEEDED": .cardSpendLimitExceeded
            case "CONTACT_CARD_ISSUER": .contactCardIssuer
            case "CUSTOMER_ASA_TIMEOUT": .customerAsaTimeout
            case "CUSTOM_ASA_RESULT": .customAsaResult
            case "DECLINED": .declined
            case "DO_NOT_HONOR": .doNotHonor
            case "DRIVER_NUMBER_INVALID": .driverNumberInvalid
            case "FORMAT_ERROR": .formatError
            case "INSUFFICIENT_FUNDING_SOURCE_BALANCE": .insufficientFundingSourceBalance
            case "INSUFFICIENT_FUNDS": .insufficientFunds
            case "LITHIC_SYSTEM_ERROR": .lithicSystemError
            case "LITHIC_SYSTEM_RATE_LIMIT": .lithicSystemRateLimit
            case "MALFORMED_ASA_RESPONSE": .malformedAsaResponse
            case "MERCHANT_INVALID": .merchantInvalid
            case "MERCHANT_LOCKED_CARD_ATTEMPTED_ELSEWHERE": .merchantLockedCardAttemptedElsewhere
            case "MERCHANT_NOT_PERMITTED": .merchantNotPermitted
            case "OVER_REVERSAL_ATTEMPTED": .overReversalAttempted
            case "PIN_BLOCKED": .pinBlocked
            case "PROGRAM_CARD_SPEND_LIMIT_EXCEEDED": .programCardSpendLimitExceeded
            case "PROGRAM_SUSPENDED": .programSuspended
            case "PROGRAM_USAGE_RESTRICTION": .programUsageRestriction
            case "REVERSAL_UNMATCHED": .reversalUnmatched
            case "SCA_REQUIRED": .scaRequired
            case "SECURITY_VIOLATION": .securityViolation
            case "SINGLE_USE_CARD_REATTEMPTED": .singleUseCardReattempted
            case "SUSPECTED_FRAUD": .suspectedFraud
            case "TRANSACTION_INVALID": .transactionInvalid
            case "TRANSACTION_NOT_PERMITTED_TO_ACQUIRER_OR_TERMINAL": .transactionNotPermittedToAcquirerOrTerminal
            case "TRANSACTION_NOT_PERMITTED_TO_ISSUER_OR_CARDHOLDER": .transactionNotPermittedToIssuerOrCardholder
            case "TRANSACTION_PREVIOUSLY_COMPLETED": .transactionPreviouslyCompleted
            case "UNAUTHORIZED_MERCHANT": .unauthorizedMerchant
            case "VEHICLE_NUMBER_INVALID": .vehicleNumberInvalid
            case "CARDHOLDER_CHALLENGED": .cardholderChallenged
            case "CARDHOLDER_CHALLENGE_FAILED": .cardholderChallengeFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountDailySpendLimitExceeded: "ACCOUNT_DAILY_SPEND_LIMIT_EXCEEDED"
        case .accountDelinquent: "ACCOUNT_DELINQUENT"
        case .accountInactive: "ACCOUNT_INACTIVE"
        case .accountLifetimeSpendLimitExceeded: "ACCOUNT_LIFETIME_SPEND_LIMIT_EXCEEDED"
        case .accountMonthlySpendLimitExceeded: "ACCOUNT_MONTHLY_SPEND_LIMIT_EXCEEDED"
        case .accountPaused: "ACCOUNT_PAUSED"
        case .accountUnderReview: "ACCOUNT_UNDER_REVIEW"
        case .addressIncorrect: "ADDRESS_INCORRECT"
        case .approved: "APPROVED"
        case .authRuleAllowedCountry: "AUTH_RULE_ALLOWED_COUNTRY"
        case .authRuleAllowedMcc: "AUTH_RULE_ALLOWED_MCC"
        case .authRuleBlockedCountry: "AUTH_RULE_BLOCKED_COUNTRY"
        case .authRuleBlockedMcc: "AUTH_RULE_BLOCKED_MCC"
        case .authRule: "AUTH_RULE"
        case .cardClosed: "CARD_CLOSED"
        case .cardCryptogramValidationFailure: "CARD_CRYPTOGRAM_VALIDATION_FAILURE"
        case .cardExpired: "CARD_EXPIRED"
        case .cardExpiryDateIncorrect: "CARD_EXPIRY_DATE_INCORRECT"
        case .cardInvalid: "CARD_INVALID"
        case .cardNotActivated: "CARD_NOT_ACTIVATED"
        case .cardPaused: "CARD_PAUSED"
        case .cardPinIncorrect: "CARD_PIN_INCORRECT"
        case .cardRestricted: "CARD_RESTRICTED"
        case .cardSecurityCodeIncorrect: "CARD_SECURITY_CODE_INCORRECT"
        case .cardSpendLimitExceeded: "CARD_SPEND_LIMIT_EXCEEDED"
        case .contactCardIssuer: "CONTACT_CARD_ISSUER"
        case .customerAsaTimeout: "CUSTOMER_ASA_TIMEOUT"
        case .customAsaResult: "CUSTOM_ASA_RESULT"
        case .declined: "DECLINED"
        case .doNotHonor: "DO_NOT_HONOR"
        case .driverNumberInvalid: "DRIVER_NUMBER_INVALID"
        case .formatError: "FORMAT_ERROR"
        case .insufficientFundingSourceBalance: "INSUFFICIENT_FUNDING_SOURCE_BALANCE"
        case .insufficientFunds: "INSUFFICIENT_FUNDS"
        case .lithicSystemError: "LITHIC_SYSTEM_ERROR"
        case .lithicSystemRateLimit: "LITHIC_SYSTEM_RATE_LIMIT"
        case .malformedAsaResponse: "MALFORMED_ASA_RESPONSE"
        case .merchantInvalid: "MERCHANT_INVALID"
        case .merchantLockedCardAttemptedElsewhere: "MERCHANT_LOCKED_CARD_ATTEMPTED_ELSEWHERE"
        case .merchantNotPermitted: "MERCHANT_NOT_PERMITTED"
        case .overReversalAttempted: "OVER_REVERSAL_ATTEMPTED"
        case .pinBlocked: "PIN_BLOCKED"
        case .programCardSpendLimitExceeded: "PROGRAM_CARD_SPEND_LIMIT_EXCEEDED"
        case .programSuspended: "PROGRAM_SUSPENDED"
        case .programUsageRestriction: "PROGRAM_USAGE_RESTRICTION"
        case .reversalUnmatched: "REVERSAL_UNMATCHED"
        case .scaRequired: "SCA_REQUIRED"
        case .securityViolation: "SECURITY_VIOLATION"
        case .singleUseCardReattempted: "SINGLE_USE_CARD_REATTEMPTED"
        case .suspectedFraud: "SUSPECTED_FRAUD"
        case .transactionInvalid: "TRANSACTION_INVALID"
        case .transactionNotPermittedToAcquirerOrTerminal: "TRANSACTION_NOT_PERMITTED_TO_ACQUIRER_OR_TERMINAL"
        case .transactionNotPermittedToIssuerOrCardholder: "TRANSACTION_NOT_PERMITTED_TO_ISSUER_OR_CARDHOLDER"
        case .transactionPreviouslyCompleted: "TRANSACTION_PREVIOUSLY_COMPLETED"
        case .unauthorizedMerchant: "UNAUTHORIZED_MERCHANT"
        case .vehicleNumberInvalid: "VEHICLE_NUMBER_INVALID"
        case .cardholderChallenged: "CARDHOLDER_CHALLENGED"
        case .cardholderChallengeFailed: "CARDHOLDER_CHALLENGE_FAILED"
        case .other(let value): value
        }
    }
}

extension Lithic.ResultAuthorizationAction.DeclineActionAuthorization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decline = "DECLINE"
    }
}

extension Lithic.ResultAuthorizationAction.DeclineActionAuthorization {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountDailySpendLimitExceeded
        case accountDelinquent
        case accountInactive
        case accountLifetimeSpendLimitExceeded
        case accountMonthlySpendLimitExceeded
        case accountPaused
        case accountUnderReview
        case addressIncorrect
        case approved
        case authRuleAllowedCountry
        case authRuleAllowedMcc
        case authRuleBlockedCountry
        case authRuleBlockedMcc
        case authRule
        case cardClosed
        case cardCryptogramValidationFailure
        case cardExpired
        case cardExpiryDateIncorrect
        case cardInvalid
        case cardNotActivated
        case cardPaused
        case cardPinIncorrect
        case cardRestricted
        case cardSecurityCodeIncorrect
        case cardSpendLimitExceeded
        case contactCardIssuer
        case customerAsaTimeout
        case customAsaResult
        case declined
        case doNotHonor
        case driverNumberInvalid
        case formatError
        case insufficientFundingSourceBalance
        case insufficientFunds
        case lithicSystemError
        case lithicSystemRateLimit
        case malformedAsaResponse
        case merchantInvalid
        case merchantLockedCardAttemptedElsewhere
        case merchantNotPermitted
        case overReversalAttempted
        case pinBlocked
        case programCardSpendLimitExceeded
        case programSuspended
        case programUsageRestriction
        case reversalUnmatched
        case scaRequired
        case securityViolation
        case singleUseCardReattempted
        case suspectedFraud
        case transactionInvalid
        case transactionNotPermittedToAcquirerOrTerminal
        case transactionNotPermittedToIssuerOrCardholder
        case transactionPreviouslyCompleted
        case unauthorizedMerchant
        case vehicleNumberInvalid
        case cardholderChallenged
        case cardholderChallengeFailed
        case other(String)
    }
}

extension Lithic.ResultAuthorizationAction.ChallengeActionAuthorization.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.ResultAuthorizationAction.ChallengeActionAuthorization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case challenge = "CHALLENGE"
    }
}

extension Lithic.ResultAuthorizationAction {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("DECLINE") { return .declineActionAuthorization(try Lithic.ResultAuthorizationAction.DeclineActionAuthorization.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CHALLENGE") {
                    return .challengeActionAuthorization(try Lithic.ResultAuthorizationAction.ChallengeActionAuthorization.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .declineActionAuthorization(let value): try Lithic.ResultAuthorizationAction.DeclineActionAuthorization.coder.json(value)
                case .challengeActionAuthorization(let value): try Lithic.ResultAuthorizationAction.ChallengeActionAuthorization.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.ResultAuthorizationAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeclineActionAuthorization: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.ResultAuthorizationAction.DeclineActionAuthorization.TypeValue
        public var code: Lithic.ResultAuthorizationAction.DeclineActionAuthorization.Code

        public init(code: Lithic.ResultAuthorizationAction.DeclineActionAuthorization.Code) {
            self.code = code
            self.type = .decline
        }

        private init(type: Lithic.ResultAuthorizationAction.DeclineActionAuthorization.TypeValue, code: Lithic.ResultAuthorizationAction.DeclineActionAuthorization.Code) {
            self.type = type
            self.code = code
        }
    }
}

extension Lithic.ResultAuthorizationAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChallengeActionAuthorization: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.ResultAuthorizationAction.ChallengeActionAuthorization.TypeValue

        public init() {
            self.type = .challenge
        }

        private init(type: Lithic.ResultAuthorizationAction.ChallengeActionAuthorization.TypeValue) {
            self.type = type
        }
    }
}
