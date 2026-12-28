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
    public struct BankAccountApiResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var owner: String
        public var routingNumber: String
        public var lastFour: String
        public var currency: String
        public var country: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var verificationAttempts: Int64
        public var type: Lithic.BankAccountApiResponse.TypeValue
        public var verificationMethod: Lithic.BankAccountApiResponse.VerificationMethod
        public var ownerType: Lithic.BankAccountApiResponse.OwnerType
        public var state: Lithic.BankAccountApiResponse.State
        public var verificationState: Lithic.BankAccountApiResponse.VerificationState
        public var name: String?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var companyId: String?
        public var dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var doingBusinessAs: String?
        public var userDefinedId: String?
        public var verificationFailedReason: String?
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var address: Lithic.ExternalBankAccountAddress?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            owner: String,
            routingNumber: String,
            lastFour: String,
            currency: String,
            country: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            verificationAttempts: Int64,
            type: Lithic.BankAccountApiResponse.TypeValue,
            verificationMethod: Lithic.BankAccountApiResponse.VerificationMethod,
            ownerType: Lithic.BankAccountApiResponse.OwnerType,
            state: Lithic.BankAccountApiResponse.State,
            verificationState: Lithic.BankAccountApiResponse.VerificationState,
            name: String? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            companyId: String? = nil,
            dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            doingBusinessAs: String? = nil,
            userDefinedId: String? = nil,
            verificationFailedReason: String? = nil,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            address: Lithic.ExternalBankAccountAddress? = nil
        ) {
            self.token = token
            self.owner = owner
            self.routingNumber = routingNumber
            self.lastFour = lastFour
            self.currency = currency
            self.country = country
            self.created = created
            self.verificationAttempts = verificationAttempts
            self.type = type
            self.verificationMethod = verificationMethod
            self.ownerType = ownerType
            self.state = state
            self.verificationState = verificationState
            self.name = name
            self.accountToken = accountToken
            self.companyId = companyId
            self.dob = dob
            self.doingBusinessAs = doingBusinessAs
            self.userDefinedId = userDefinedId
            self.verificationFailedReason = verificationFailedReason
            self.financialAccountToken = financialAccountToken
            self.address = address
        }
    }
}

extension Lithic.BankAccountApiResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECKING": .checking
            case "SAVINGS": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "CHECKING"
        case .savings: "SAVINGS"
        case .other(let value): value
        }
    }
}

extension Lithic.BankAccountApiResponse.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "MICRO_DEPOSIT": .microDeposit
            case "PRENOTE": .prenote
            case "EXTERNALLY_VERIFIED": .externallyVerified
            case "UNVERIFIED": .unverified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "MANUAL"
        case .microDeposit: "MICRO_DEPOSIT"
        case .prenote: "PRENOTE"
        case .externallyVerified: "EXTERNALLY_VERIFIED"
        case .unverified: "UNVERIFIED"
        case .other(let value): value
        }
    }
}

extension Lithic.BankAccountApiResponse.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDIVIDUAL": .individual
            case "BUSINESS": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "INDIVIDUAL"
        case .business: "BUSINESS"
        case .other(let value): value
        }
    }
}

extension Lithic.BankAccountApiResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "CLOSED": .closed
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .closed: "CLOSED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Lithic.BankAccountApiResponse.VerificationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "ENABLED": .enabled
            case "FAILED_VERIFICATION": .failedVerification
            case "INSUFFICIENT_FUNDS": .insufficientFunds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .enabled: "ENABLED"
        case .failedVerification: "FAILED_VERIFICATION"
        case .insufficientFunds: "INSUFFICIENT_FUNDS"
        case .other(let value): value
        }
    }
}

extension Lithic.BankAccountApiResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Lithic.BankAccountApiResponse {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case microDeposit
        case prenote
        case externallyVerified
        case unverified
        case other(String)
    }
}

extension Lithic.BankAccountApiResponse {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}

extension Lithic.BankAccountApiResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case closed
        case paused
        case other(String)
    }
}

extension Lithic.BankAccountApiResponse {
    public enum VerificationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case enabled
        case failedVerification
        case insufficientFunds
        case other(String)
    }
}
