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
    public struct CardTransaction: Hashable, Sendable, JSON.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var amount: Int64
        public var amounts: Lithic.TransactionAmounts
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var merchant: Lithic.TransactionMerchant
        public var merchantCurrency: String
        public var result: Lithic.CardTransaction.Result
        public var settledAmount: Int64
        public var status: Lithic.CardTransaction.Status
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tags: [String: String]
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var acquirerFee: Int64?
        public var acquirerReferenceNumber: String?
        public var authorizationAmount: Int64?
        public var authorizationCode: String?
        public var avs: Lithic.Avs?
        public var cardholderAuthentication: Lithic.CardholderAuthentication?
        public var events: [Lithic.TransactionEvent]?
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var serviceLocation: Lithic.ServiceLocation?
        public var merchantAmount: Int64?
        public var merchantAuthorizationAmount: Int64?
        public var network: Lithic.CardTransaction.Network?
        public var networkRiskScore: Int64?
        public var pos: Lithic.Pos?
        public var tokenInfo: Lithic.TokenInfo?

        @inline(never)
        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            amount: Int64,
            amounts: Lithic.TransactionAmounts,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchant: Lithic.TransactionMerchant,
            merchantCurrency: String,
            result: Lithic.CardTransaction.Result,
            settledAmount: Int64,
            status: Lithic.CardTransaction.Status,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tags: [String: String],
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acquirerFee: Int64? = nil,
            acquirerReferenceNumber: String? = nil,
            authorizationAmount: Int64? = nil,
            authorizationCode: String? = nil,
            avs: Lithic.Avs? = nil,
            cardholderAuthentication: Lithic.CardholderAuthentication? = nil,
            events: [Lithic.TransactionEvent]? = nil,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serviceLocation: Lithic.ServiceLocation? = nil,
            merchantAmount: Int64? = nil,
            merchantAuthorizationAmount: Int64? = nil,
            network: Lithic.CardTransaction.Network? = nil,
            networkRiskScore: Int64? = nil,
            pos: Lithic.Pos? = nil,
            tokenInfo: Lithic.TokenInfo? = nil
        ) {
            self.accountToken = accountToken
            self.amount = amount
            self.amounts = amounts
            self.cardToken = cardToken
            self.created = created
            self.merchant = merchant
            self.merchantCurrency = merchantCurrency
            self.result = result
            self.settledAmount = settledAmount
            self.status = status
            self.token = token
            self.tags = tags
            self.updated = updated
            self.acquirerFee = acquirerFee
            self.acquirerReferenceNumber = acquirerReferenceNumber
            self.authorizationAmount = authorizationAmount
            self.authorizationCode = authorizationCode
            self.avs = avs
            self.cardholderAuthentication = cardholderAuthentication
            self.events = events
            self.financialAccountToken = financialAccountToken
            self.serviceLocation = serviceLocation
            self.merchantAmount = merchantAmount
            self.merchantAuthorizationAmount = merchantAuthorizationAmount
            self.network = network
            self.networkRiskScore = networkRiskScore
            self.pos = pos
            self.tokenInfo = tokenInfo
        }
    }
}

extension Lithic.CardTransaction.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLPOINT": .allpoint
            case "AMEX": .amex
            case "INTERLINK": .interlink
            case "MAESTRO": .maestro
            case "MASTERCARD": .mastercard
            case "MONEYPASS": .moneypass
            case "NYCE": .nyce
            case "UNKNOWN": .unknown
            case "VISA": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allpoint: "ALLPOINT"
        case .amex: "AMEX"
        case .interlink: "INTERLINK"
        case .maestro: "MAESTRO"
        case .mastercard: "MASTERCARD"
        case .moneypass: "MONEYPASS"
        case .nyce: "NYCE"
        case .unknown: "UNKNOWN"
        case .visa: "VISA"
        case .other(let value): value
        }
    }
}

extension Lithic.CardTransaction.Result {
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

extension Lithic.CardTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DECLINED": .declined
            case "EXPIRED": .expired
            case "PENDING": .pending
            case "SETTLED": .settled
            case "VOIDED": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .declined: "DECLINED"
        case .expired: "EXPIRED"
        case .pending: "PENDING"
        case .settled: "SETTLED"
        case .voided: "VOIDED"
        case .other(let value): value
        }
    }
}

extension Lithic.CardTransaction {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allpoint
        case amex
        case interlink
        case maestro
        case mastercard
        case moneypass
        case nyce
        case unknown
        case visa
        case other(String)
    }
}

extension Lithic.CardTransaction {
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

extension Lithic.CardTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case declined
        case expired
        case pending
        case settled
        case voided
        case other(String)
    }
}
