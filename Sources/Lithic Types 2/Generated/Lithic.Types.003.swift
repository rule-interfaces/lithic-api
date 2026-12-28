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
    public struct AccountHolder: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var beneficialOwnerIndividuals: [Lithic.AccountHolderIndividualResponse]?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessEntity: Lithic.AccountHolderBusinessResponse?
        public var controlPerson: Lithic.AccountHolderIndividualResponse?
        public var email: String?
        public var exemptionType: Lithic.AccountHolder.ExemptionType?
        public var externalId: String?
        public var individual: Lithic.AccountHolderIndividualResponse?
        public var naicsCode: String?
        public var natureOfBusiness: String?
        public var phoneNumber: String?
        public var status: Lithic.AccountHolder.Status?
        public var statusReasons: [Lithic.AccountHolder.StatusReasons]?
        public var userType: Lithic.AccountHolder.UserType?
        public var verificationApplication: Lithic.AccountHolderVerificationApplication?
        public var requiredDocuments: [Lithic.RequiredDocument]?
        public var websiteUrl: String?

        @inline(never)
        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            beneficialOwnerIndividuals: [Lithic.AccountHolderIndividualResponse]? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessEntity: Lithic.AccountHolderBusinessResponse? = nil,
            controlPerson: Lithic.AccountHolderIndividualResponse? = nil,
            email: String? = nil,
            exemptionType: Lithic.AccountHolder.ExemptionType? = nil,
            externalId: String? = nil,
            individual: Lithic.AccountHolderIndividualResponse? = nil,
            naicsCode: String? = nil,
            natureOfBusiness: String? = nil,
            phoneNumber: String? = nil,
            status: Lithic.AccountHolder.Status? = nil,
            statusReasons: [Lithic.AccountHolder.StatusReasons]? = nil,
            userType: Lithic.AccountHolder.UserType? = nil,
            verificationApplication: Lithic.AccountHolderVerificationApplication? = nil,
            requiredDocuments: [Lithic.RequiredDocument]? = nil,
            websiteUrl: String? = nil
        ) {
            self.created = created
            self.token = token
            self.accountToken = accountToken
            self.beneficialOwnerIndividuals = beneficialOwnerIndividuals
            self.businessAccountToken = businessAccountToken
            self.businessEntity = businessEntity
            self.controlPerson = controlPerson
            self.email = email
            self.exemptionType = exemptionType
            self.externalId = externalId
            self.individual = individual
            self.naicsCode = naicsCode
            self.natureOfBusiness = natureOfBusiness
            self.phoneNumber = phoneNumber
            self.status = status
            self.statusReasons = statusReasons
            self.userType = userType
            self.verificationApplication = verificationApplication
            self.requiredDocuments = requiredDocuments
            self.websiteUrl = websiteUrl
        }
    }
}

extension Lithic.AccountHolder.ExemptionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZED_USER": .authorizedUser
            case "PREPAID_CARD_USER": .prepaidCardUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizedUser: "AUTHORIZED_USER"
        case .prepaidCardUser: "PREPAID_CARD_USER"
        case .other(let value): value
        }
    }
}

extension Lithic.AccountHolder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "PENDING_REVIEW": .pendingReview
            case "PENDING_DOCUMENT": .pendingDocument
            case "PENDING_RESUBMIT": .pendingResubmit
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .pendingReview: "PENDING_REVIEW"
        case .pendingDocument: "PENDING_DOCUMENT"
        case .pendingResubmit: "PENDING_RESUBMIT"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Lithic.AccountHolder.StatusReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADDRESS_VERIFICATION_FAILURE": .addressVerificationFailure
            case "AGE_THRESHOLD_FAILURE": .ageThresholdFailure
            case "COMPLETE_VERIFICATION_FAILURE": .completeVerificationFailure
            case "DOB_VERIFICATION_FAILURE": .dobVerificationFailure
            case "ID_VERIFICATION_FAILURE": .idVerificationFailure
            case "MAX_DOCUMENT_ATTEMPTS": .maxDocumentAttempts
            case "MAX_RESUBMISSION_ATTEMPTS": .maxResubmissionAttempts
            case "NAME_VERIFICATION_FAILURE": .nameVerificationFailure
            case "OTHER_VERIFICATION_FAILURE": .otherVerificationFailure
            case "RISK_THRESHOLD_FAILURE": .riskThresholdFailure
            case "WATCHLIST_ALERT_FAILURE": .watchlistAlertFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addressVerificationFailure: "ADDRESS_VERIFICATION_FAILURE"
        case .ageThresholdFailure: "AGE_THRESHOLD_FAILURE"
        case .completeVerificationFailure: "COMPLETE_VERIFICATION_FAILURE"
        case .dobVerificationFailure: "DOB_VERIFICATION_FAILURE"
        case .idVerificationFailure: "ID_VERIFICATION_FAILURE"
        case .maxDocumentAttempts: "MAX_DOCUMENT_ATTEMPTS"
        case .maxResubmissionAttempts: "MAX_RESUBMISSION_ATTEMPTS"
        case .nameVerificationFailure: "NAME_VERIFICATION_FAILURE"
        case .otherVerificationFailure: "OTHER_VERIFICATION_FAILURE"
        case .riskThresholdFailure: "RISK_THRESHOLD_FAILURE"
        case .watchlistAlertFailure: "WATCHLIST_ALERT_FAILURE"
        case .other(let value): value
        }
    }
}

extension Lithic.AccountHolder.UserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUSINESS": .business
            case "INDIVIDUAL": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "BUSINESS"
        case .individual: "INDIVIDUAL"
        case .other(let value): value
        }
    }
}

extension Lithic.AccountHolder {
    public enum ExemptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizedUser
        case prepaidCardUser
        case other(String)
    }
}

extension Lithic.AccountHolder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pendingReview
        case pendingDocument
        case pendingResubmit
        case rejected
        case other(String)
    }
}

extension Lithic.AccountHolder {
    public enum StatusReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addressVerificationFailure
        case ageThresholdFailure
        case completeVerificationFailure
        case dobVerificationFailure
        case idVerificationFailure
        case maxDocumentAttempts
        case maxResubmissionAttempts
        case nameVerificationFailure
        case otherVerificationFailure
        case riskThresholdFailure
        case watchlistAlertFailure
        case other(String)
    }
}

extension Lithic.AccountHolder {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case other(String)
    }
}
