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
    public struct TransactionEvent: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amounts: Lithic.TransactionEventAmounts
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var detailedResults: [Lithic.TransactionEvent.DetailedResults]
        public var ruleResults: [Lithic.RuleResult]
        public var effectivePolarity: Lithic.TransactionEvent.EffectivePolarity
        public var result: Lithic.TransactionEvent.Result
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: Lithic.TransactionEvent.TypeValue
        public var accountType: Lithic.TransactionEvent.AccountType?
        public var networkInfo: Lithic.NetworkInfo?
        public var networkSpecificData: Lithic.NetworkSpecificData?
        public var decisionMadeBy: Lithic.TransactionEvent.DecisionMadeBy?

        public init(
            amount: Int64,
            amounts: Lithic.TransactionEventAmounts,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            detailedResults: [Lithic.TransactionEvent.DetailedResults],
            ruleResults: [Lithic.RuleResult],
            effectivePolarity: Lithic.TransactionEvent.EffectivePolarity,
            result: Lithic.TransactionEvent.Result,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Lithic.TransactionEvent.TypeValue,
            accountType: Lithic.TransactionEvent.AccountType? = nil,
            networkInfo: Lithic.NetworkInfo? = nil,
            networkSpecificData: Lithic.NetworkSpecificData? = nil,
            decisionMadeBy: Lithic.TransactionEvent.DecisionMadeBy? = nil
        ) {
            self.amount = amount
            self.amounts = amounts
            self.created = created
            self.detailedResults = detailedResults
            self.ruleResults = ruleResults
            self.effectivePolarity = effectivePolarity
            self.result = result
            self.token = token
            self.type = type
            self.accountType = accountType
            self.networkInfo = networkInfo
            self.networkSpecificData = networkSpecificData
            self.decisionMadeBy = decisionMadeBy
        }
    }
}

extension Lithic.TransactionEvent.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "CHECKING": .checking
            case "SAVINGS": .savings
            case "CREDIT_CARD": .creditCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .checking: "CHECKING"
        case .savings: "SAVINGS"
        case .creditCard: "CREDIT_CARD"
        case .other(let value): value
        }
    }
}

extension Lithic.TransactionEvent.DecisionMadeBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMER_ENDPOINT": .customerEndpoint
            case "CUSTOMER_RULES": .customerRules
            case "LITHIC_RULES": .lithicRules
            case "ASA_FALLBACK_RULES": .asaFallbackRules
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerEndpoint: "CUSTOMER_ENDPOINT"
        case .customerRules: "CUSTOMER_RULES"
        case .lithicRules: "LITHIC_RULES"
        case .asaFallbackRules: "ASA_FALLBACK_RULES"
        case .other(let value): value
        }
    }
}

extension Lithic.TransactionEvent.DetailedResults {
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

extension Lithic.TransactionEvent.EffectivePolarity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension Lithic.TransactionEvent.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT_PAUSED": .accountPaused
            case "ACCOUNT_STATE_REVIEW": .accountStateReview
            case "ACCOUNT_STATE_TRANSACTION_FAIL": .accountStateTransactionFail
            case "APPROVED": .approved
            case "BANK_CONNECTION_ERROR": .bankConnectionError
            case "BANK_NOT_VERIFIED": .bankNotVerified
            case "CARD_CLOSED": .cardClosed
            case "CARD_PAUSED": .cardPaused
            case "DECLINED": .declined
            case "DO_NOT_HONOR_ADVICE": .doNotHonorAdvice
            case "FRAUD_ADVICE": .fraudAdvice
            case "IGNORED_TTL_EXPIRY": .ignoredTtlExpiry
            case "SUSPECTED_FRAUD": .suspectedFraud
            case "INACTIVE_ACCOUNT": .inactiveAccount
            case "INCORRECT_PIN": .incorrectPin
            case "INVALID_CARD_DETAILS": .invalidCardDetails
            case "INSUFFICIENT_FUNDS": .insufficientFunds
            case "INSUFFICIENT_FUNDS_PRELOAD": .insufficientFundsPreload
            case "INVALID_TRANSACTION": .invalidTransaction
            case "MERCHANT_BLACKLIST": .merchantBlacklist
            case "MERCHANT_INVALID_ADVICE": .merchantInvalidAdvice
            case "ORIGINAL_NOT_FOUND": .originalNotFound
            case "PREVIOUSLY_COMPLETED": .previouslyCompleted
            case "SINGLE_USE_RECHARGED": .singleUseRecharged
            case "SWITCH_INOPERATIVE_ADVICE": .switchInoperativeAdvice
            case "UNAUTHORIZED_MERCHANT": .unauthorizedMerchant
            case "UNKNOWN_CARDUSER": .unknownCarduser
            case "UNKNOWN_HOST_TIMEOUT": .unknownHostTimeout
            case "USER_TRANSACTION_LIMIT": .userTransactionLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPaused: "ACCOUNT_PAUSED"
        case .accountStateReview: "ACCOUNT_STATE_REVIEW"
        case .accountStateTransactionFail: "ACCOUNT_STATE_TRANSACTION_FAIL"
        case .approved: "APPROVED"
        case .bankConnectionError: "BANK_CONNECTION_ERROR"
        case .bankNotVerified: "BANK_NOT_VERIFIED"
        case .cardClosed: "CARD_CLOSED"
        case .cardPaused: "CARD_PAUSED"
        case .declined: "DECLINED"
        case .doNotHonorAdvice: "DO_NOT_HONOR_ADVICE"
        case .fraudAdvice: "FRAUD_ADVICE"
        case .ignoredTtlExpiry: "IGNORED_TTL_EXPIRY"
        case .suspectedFraud: "SUSPECTED_FRAUD"
        case .inactiveAccount: "INACTIVE_ACCOUNT"
        case .incorrectPin: "INCORRECT_PIN"
        case .invalidCardDetails: "INVALID_CARD_DETAILS"
        case .insufficientFunds: "INSUFFICIENT_FUNDS"
        case .insufficientFundsPreload: "INSUFFICIENT_FUNDS_PRELOAD"
        case .invalidTransaction: "INVALID_TRANSACTION"
        case .merchantBlacklist: "MERCHANT_BLACKLIST"
        case .merchantInvalidAdvice: "MERCHANT_INVALID_ADVICE"
        case .originalNotFound: "ORIGINAL_NOT_FOUND"
        case .previouslyCompleted: "PREVIOUSLY_COMPLETED"
        case .singleUseRecharged: "SINGLE_USE_RECHARGED"
        case .switchInoperativeAdvice: "SWITCH_INOPERATIVE_ADVICE"
        case .unauthorizedMerchant: "UNAUTHORIZED_MERCHANT"
        case .unknownCarduser: "UNKNOWN_CARDUSER"
        case .unknownHostTimeout: "UNKNOWN_HOST_TIMEOUT"
        case .userTransactionLimit: "USER_TRANSACTION_LIMIT"
        case .other(let value): value
        }
    }
}

extension Lithic.TransactionEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION": .authorization
            case "AUTHORIZATION_ADVICE": .authorizationAdvice
            case "AUTHORIZATION_EXPIRY": .authorizationExpiry
            case "AUTHORIZATION_REVERSAL": .authorizationReversal
            case "BALANCE_INQUIRY": .balanceInquiry
            case "CLEARING": .clearing
            case "CORRECTION_CREDIT": .correctionCredit
            case "CORRECTION_DEBIT": .correctionDebit
            case "CREDIT_AUTHORIZATION": .creditAuthorization
            case "CREDIT_AUTHORIZATION_ADVICE": .creditAuthorizationAdvice
            case "FINANCIAL_AUTHORIZATION": .financialAuthorization
            case "FINANCIAL_CREDIT_AUTHORIZATION": .financialCreditAuthorization
            case "RETURN": .`return`
            case "RETURN_REVERSAL": .returnReversal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "AUTHORIZATION"
        case .authorizationAdvice: "AUTHORIZATION_ADVICE"
        case .authorizationExpiry: "AUTHORIZATION_EXPIRY"
        case .authorizationReversal: "AUTHORIZATION_REVERSAL"
        case .balanceInquiry: "BALANCE_INQUIRY"
        case .clearing: "CLEARING"
        case .correctionCredit: "CORRECTION_CREDIT"
        case .correctionDebit: "CORRECTION_DEBIT"
        case .creditAuthorization: "CREDIT_AUTHORIZATION"
        case .creditAuthorizationAdvice: "CREDIT_AUTHORIZATION_ADVICE"
        case .financialAuthorization: "FINANCIAL_AUTHORIZATION"
        case .financialCreditAuthorization: "FINANCIAL_CREDIT_AUTHORIZATION"
        case .`return`: "RETURN"
        case .returnReversal: "RETURN_REVERSAL"
        case .other(let value): value
        }
    }
}

extension Lithic.TransactionEvent {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case checking
        case savings
        case creditCard
        case other(String)
    }
}

extension Lithic.TransactionEvent {
    public enum DecisionMadeBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerEndpoint
        case customerRules
        case lithicRules
        case asaFallbackRules
        case other(String)
    }
}

extension Lithic.TransactionEvent {
    public enum DetailedResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Lithic.TransactionEvent {
    public enum EffectivePolarity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension Lithic.TransactionEvent {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPaused
        case accountStateReview
        case accountStateTransactionFail
        case approved
        case bankConnectionError
        case bankNotVerified
        case cardClosed
        case cardPaused
        case declined
        case doNotHonorAdvice
        case fraudAdvice
        case ignoredTtlExpiry
        case suspectedFraud
        case inactiveAccount
        case incorrectPin
        case invalidCardDetails
        case insufficientFunds
        case insufficientFundsPreload
        case invalidTransaction
        case merchantBlacklist
        case merchantInvalidAdvice
        case originalNotFound
        case previouslyCompleted
        case singleUseRecharged
        case switchInoperativeAdvice
        case unauthorizedMerchant
        case unknownCarduser
        case unknownHostTimeout
        case userTransactionLimit
        case other(String)
    }
}

extension Lithic.TransactionEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case authorizationAdvice
        case authorizationExpiry
        case authorizationReversal
        case balanceInquiry
        case clearing
        case correctionCredit
        case correctionDebit
        case creditAuthorization
        case creditAuthorizationAdvice
        case financialAuthorization
        case financialCreditAuthorization
        case `return`
        case returnReversal
        case other(String)
    }
}
