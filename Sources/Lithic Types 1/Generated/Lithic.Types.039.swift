public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRuleResult: Hashable, Sendable, JSON.Coded {
        public var eventStream: Lithic.AuthRuleResult.EventStream
        public var actions: Lithic.AuthRuleResult.Actions
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var evaluationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ruleVersion: Int64?
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var mode: Lithic.AuthRuleResult.Mode?

        public init(
            eventStream: Lithic.AuthRuleResult.EventStream,
            actions: Lithic.AuthRuleResult.Actions,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            evaluationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ruleVersion: Int64? = nil,
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            mode: Lithic.AuthRuleResult.Mode? = nil
        ) {
            self.eventStream = eventStream
            self.actions = actions
            self.token = token
            self.authRuleToken = authRuleToken
            self.eventToken = eventToken
            self.evaluationTime = evaluationTime
            self.ruleVersion = ruleVersion
            self.transactionToken = transactionToken
            self.mode = mode
        }
    }
}

extension Lithic.AuthRuleResult.Mode {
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

extension Lithic.AuthRuleResult.EventStream {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZATION": .authorization
            case "ASA_FALLBACK_AUTHORIZATION": .asaFallbackAuthorization
            case "THREE_DS_AUTHENTICATION": .threeDsAuthentication
            case "TOKENIZATION": .tokenization
            case "ACH_CREDIT_RECEIPT": .achCreditReceipt
            case "ACH_DEBIT_RECEIPT": .achDebitReceipt
            case "CARD_TRANSACTION_UPDATE": .cardTransactionUpdate
            case "ACH_PAYMENT_UPDATE": .achPaymentUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "AUTHORIZATION"
        case .asaFallbackAuthorization: "ASA_FALLBACK_AUTHORIZATION"
        case .threeDsAuthentication: "THREE_DS_AUTHENTICATION"
        case .tokenization: "TOKENIZATION"
        case .achCreditReceipt: "ACH_CREDIT_RECEIPT"
        case .achDebitReceipt: "ACH_DEBIT_RECEIPT"
        case .cardTransactionUpdate: "CARD_TRANSACTION_UPDATE"
        case .achPaymentUpdate: "ACH_PAYMENT_UPDATE"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.TypeValue {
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

extension Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.Code {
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

extension Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decline
        case challenge
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList {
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

extension Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECLINE": .decline
            case "CHALLENGE": .challenge
            case "APPROVE": .approve
            case "PARTIAL_APPROVE": .partialApprove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decline: "DECLINE"
        case .challenge: "CHALLENGE"
        case .approve: "APPROVE"
        case .partialApprove: "PARTIAL_APPROVE"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.Code {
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

extension Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decline
        case challenge
        case approve
        case partialApprove
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList {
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

extension Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList.TypeValue {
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

extension Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decline
        case challenge
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.TokenizationActionList.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECLINE": .decline
            case "REQUIRE_TFA": .requireTfa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decline: "DECLINE"
        case .requireTfa: "REQUIRE_TFA"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.TokenizationActionList.Reason {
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

extension Lithic.AuthRuleResult.Actions.TokenizationActionList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decline
        case requireTfa
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.TokenizationActionList {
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

extension Lithic.AuthRuleResult.Actions.AchActionList.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVE": .approve
            case "RETURN": .`return`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approve: "APPROVE"
        case .`return`: "RETURN"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.AchActionList.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "R01": .r01
            case "R02": .r02
            case "R03": .r03
            case "R04": .r04
            case "R05": .r05
            case "R06": .r06
            case "R07": .r07
            case "R08": .r08
            case "R09": .r09
            case "R10": .r10
            case "R11": .r11
            case "R12": .r12
            case "R13": .r13
            case "R14": .r14
            case "R15": .r15
            case "R16": .r16
            case "R17": .r17
            case "R18": .r18
            case "R19": .r19
            case "R20": .r20
            case "R21": .r21
            case "R22": .r22
            case "R23": .r23
            case "R24": .r24
            case "R25": .r25
            case "R26": .r26
            case "R27": .r27
            case "R28": .r28
            case "R29": .r29
            case "R30": .r30
            case "R31": .r31
            case "R32": .r32
            case "R33": .r33
            case "R34": .r34
            case "R35": .r35
            case "R36": .r36
            case "R37": .r37
            case "R38": .r38
            case "R39": .r39
            case "R40": .r40
            case "R41": .r41
            case "R42": .r42
            case "R43": .r43
            case "R44": .r44
            case "R45": .r45
            case "R46": .r46
            case "R47": .r47
            case "R50": .r50
            case "R51": .r51
            case "R52": .r52
            case "R53": .r53
            case "R61": .r61
            case "R62": .r62
            case "R67": .r67
            case "R68": .r68
            case "R69": .r69
            case "R70": .r70
            case "R71": .r71
            case "R72": .r72
            case "R73": .r73
            case "R74": .r74
            case "R75": .r75
            case "R76": .r76
            case "R77": .r77
            case "R80": .r80
            case "R81": .r81
            case "R82": .r82
            case "R83": .r83
            case "R84": .r84
            case "R85": .r85
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .r01: "R01"
        case .r02: "R02"
        case .r03: "R03"
        case .r04: "R04"
        case .r05: "R05"
        case .r06: "R06"
        case .r07: "R07"
        case .r08: "R08"
        case .r09: "R09"
        case .r10: "R10"
        case .r11: "R11"
        case .r12: "R12"
        case .r13: "R13"
        case .r14: "R14"
        case .r15: "R15"
        case .r16: "R16"
        case .r17: "R17"
        case .r18: "R18"
        case .r19: "R19"
        case .r20: "R20"
        case .r21: "R21"
        case .r22: "R22"
        case .r23: "R23"
        case .r24: "R24"
        case .r25: "R25"
        case .r26: "R26"
        case .r27: "R27"
        case .r28: "R28"
        case .r29: "R29"
        case .r30: "R30"
        case .r31: "R31"
        case .r32: "R32"
        case .r33: "R33"
        case .r34: "R34"
        case .r35: "R35"
        case .r36: "R36"
        case .r37: "R37"
        case .r38: "R38"
        case .r39: "R39"
        case .r40: "R40"
        case .r41: "R41"
        case .r42: "R42"
        case .r43: "R43"
        case .r44: "R44"
        case .r45: "R45"
        case .r46: "R46"
        case .r47: "R47"
        case .r50: "R50"
        case .r51: "R51"
        case .r52: "R52"
        case .r53: "R53"
        case .r61: "R61"
        case .r62: "R62"
        case .r67: "R67"
        case .r68: "R68"
        case .r69: "R69"
        case .r70: "R70"
        case .r71: "R71"
        case .r72: "R72"
        case .r73: "R73"
        case .r74: "R74"
        case .r75: "R75"
        case .r76: "R76"
        case .r77: "R77"
        case .r80: "R80"
        case .r81: "R81"
        case .r82: "R82"
        case .r83: "R83"
        case .r84: "R84"
        case .r85: "R85"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.AchActionList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case `return`
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.AchActionList {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r01
        case r02
        case r03
        case r04
        case r05
        case r06
        case r07
        case r08
        case r09
        case r10
        case r11
        case r12
        case r13
        case r14
        case r15
        case r16
        case r17
        case r18
        case r19
        case r20
        case r21
        case r22
        case r23
        case r24
        case r25
        case r26
        case r27
        case r28
        case r29
        case r30
        case r31
        case r32
        case r33
        case r34
        case r35
        case r36
        case r37
        case r38
        case r39
        case r40
        case r41
        case r42
        case r43
        case r44
        case r45
        case r46
        case r47
        case r50
        case r51
        case r52
        case r53
        case r61
        case r62
        case r67
        case r68
        case r69
        case r70
        case r71
        case r72
        case r73
        case r74
        case r75
        case r76
        case r77
        case r80
        case r81
        case r82
        case r83
        case r84
        case r85
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TAG": .tag
            case "CREATE_CASE": .createCase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tag: "TAG"
        case .createCase: "CREATE_CASE"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "ACCOUNT": .account
            case "PROGRAM": .program
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .account: "ACCOUNT"
        case .program: "PROGRAM"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tag
        case createCase
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case account
        case program
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TAG": .tag
            case "CREATE_CASE": .createCase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tag: "TAG"
        case .createCase: "CREATE_CASE"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FINANCIAL_ACCOUNT": .financialAccount
            case "PROGRAM": .program
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .financialAccount: "FINANCIAL_ACCOUNT"
        case .program: "PROGRAM"
        case .other(let value): value
        }
    }
}

extension Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tag
        case createCase
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case financialAccount
        case program
        case other(String)
    }
}

extension Lithic.AuthRuleResult.Actions {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .resultAuthorizationActionList(try JSON.Array(Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .resultAsaFallbackAuthorizationActionList(try JSON.Array(Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .resultAuthentication3DsActionList(try JSON.Array(Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .tokenizationActionList(try JSON.Array(Lithic.AuthRuleResult.Actions.TokenizationActionList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .achActionList(try JSON.Array(Lithic.AuthRuleResult.Actions.AchActionList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .cardTransactionUpdateActionList(try JSON.Array(Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .achPaymentUpdateActionList(try JSON.Array(Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .resultAuthorizationActionList(let value): try JSON.Array(Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.coder).json(value)
                case .resultAsaFallbackAuthorizationActionList(let value): try JSON.Array(Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.coder).json(value)
                case .resultAuthentication3DsActionList(let value): try JSON.Array(Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList.coder).json(value)
                case .tokenizationActionList(let value): try JSON.Array(Lithic.AuthRuleResult.Actions.TokenizationActionList.coder).json(value)
                case .achActionList(let value): try JSON.Array(Lithic.AuthRuleResult.Actions.AchActionList.coder).json(value)
                case .cardTransactionUpdateActionList(let value): try JSON.Array(Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.coder).json(value)
                case .achPaymentUpdateActionList(let value): try JSON.Array(Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.AuthRuleResult.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultAuthorizationActionList: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.TypeValue
        public var explanation: String?
        public var code: Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.Code?

        public init(
            type: Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.TypeValue,
            explanation: String? = nil,
            code: Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList.Code? = nil
        ) {
            self.type = type
            self.explanation = explanation
            self.code = code
        }
    }
}

extension Lithic.AuthRuleResult.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultAsaFallbackAuthorizationActionList: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.TypeValue
        public var explanation: String?
        public var code: Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.Code?
        public var approvedAmount: Int64?

        public init(
            type: Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.TypeValue,
            explanation: String? = nil,
            code: Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList.Code? = nil,
            approvedAmount: Int64? = nil
        ) {
            self.type = type
            self.explanation = explanation
            self.code = code
            self.approvedAmount = approvedAmount
        }
    }
}

extension Lithic.AuthRuleResult.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultAuthentication3DsActionList: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList.TypeValue
        public var explanation: String?

        public init(type: Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList.TypeValue, explanation: String? = nil) {
            self.type = type
            self.explanation = explanation
        }
    }
}

extension Lithic.AuthRuleResult.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizationActionList: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.AuthRuleResult.Actions.TokenizationActionList.TypeValue
        public var explanation: String?
        public var reason: Lithic.AuthRuleResult.Actions.TokenizationActionList.Reason?

        public init(type: Lithic.AuthRuleResult.Actions.TokenizationActionList.TypeValue, explanation: String? = nil, reason: Lithic.AuthRuleResult.Actions.TokenizationActionList.Reason? = nil) {
            self.type = type
            self.explanation = explanation
            self.reason = reason
        }
    }
}

extension Lithic.AuthRuleResult.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchActionList: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.AuthRuleResult.Actions.AchActionList.TypeValue
        public var explanation: String?
        public var code: Lithic.AuthRuleResult.Actions.AchActionList.Code?

        public init(type: Lithic.AuthRuleResult.Actions.AchActionList.TypeValue, explanation: String? = nil, code: Lithic.AuthRuleResult.Actions.AchActionList.Code? = nil) {
            self.type = type
            self.explanation = explanation
            self.code = code
        }
    }
}

extension Lithic.AuthRuleResult.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardTransactionUpdateActionList: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.TypeValue
        public var explanation: String?
        public var key: String?
        public var value: String?
        public var scope: Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.Scope?
        public var queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            type: Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.TypeValue,
            explanation: String? = nil,
            key: String? = nil,
            value: String? = nil,
            scope: Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList.Scope? = nil,
            queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.type = type
            self.explanation = explanation
            self.key = key
            self.value = value
            self.scope = scope
            self.queueToken = queueToken
        }
    }
}

extension Lithic.AuthRuleResult.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchPaymentUpdateActionList: Hashable, Sendable, JSON.Coded {
        public var type: Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.TypeValue
        public var explanation: String?
        public var key: String?
        public var value: String?
        public var scope: Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.Scope?
        public var queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            type: Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.TypeValue,
            explanation: String? = nil,
            key: String? = nil,
            value: String? = nil,
            scope: Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList.Scope? = nil,
            queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.type = type
            self.explanation = explanation
            self.key = key
            self.value = value
            self.scope = scope
            self.queueToken = queueToken
        }
    }
}

extension Lithic.AuthRuleResult {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Lithic.AuthRuleResult {
    public enum EventStream: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case asaFallbackAuthorization
        case threeDsAuthentication
        case tokenization
        case achCreditReceipt
        case achDebitReceipt
        case cardTransactionUpdate
        case achPaymentUpdate
        case other(String)
    }
}

extension Lithic.AuthRuleResult {
    public enum Actions: Hashable, Sendable, JSON.Coded {
        indirect case resultAuthorizationActionList([Lithic.AuthRuleResult.Actions.ResultAuthorizationActionList])
        indirect case resultAsaFallbackAuthorizationActionList([Lithic.AuthRuleResult.Actions.ResultAsaFallbackAuthorizationActionList])
        indirect case resultAuthentication3DsActionList([Lithic.AuthRuleResult.Actions.ResultAuthentication3DsActionList])
        indirect case tokenizationActionList([Lithic.AuthRuleResult.Actions.TokenizationActionList])
        indirect case achActionList([Lithic.AuthRuleResult.Actions.AchActionList])
        indirect case cardTransactionUpdateActionList([Lithic.AuthRuleResult.Actions.CardTransactionUpdateActionList])
        indirect case achPaymentUpdateActionList([Lithic.AuthRuleResult.Actions.AchPaymentUpdateActionList])
        case other(JSON)
    }
}
