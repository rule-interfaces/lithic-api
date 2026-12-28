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
    public struct AccountHolderResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var exemptionType: Lithic.AccountHolderResponse.ExemptionType?
        public var externalId: String?
        public var userType: Lithic.AccountHolderResponse.UserType?
        public var verificationApplication: Lithic.VerificationApplication?
        public var individual: Lithic.EntityIndividual?
        public var businessEntity: Lithic.KybBusinessEntity?
        public var beneficialOwnerIndividuals: [Lithic.EntityIndividual]?
        public var controlPerson: Lithic.EntityIndividual?
        public var naicsCode: String?
        public var natureOfBusiness: String?
        public var websiteUrl: String?
        public var email: String?
        public var phoneNumber: String?
        public var status: Lithic.AccountHolderResponse.Status?
        public var statusReasons: [Lithic.AccountHolderResponse.StatusReasons]?
        public var requiredDocuments: [Lithic.RequiredDocument]?

        @inline(never)
        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exemptionType: Lithic.AccountHolderResponse.ExemptionType? = nil,
            externalId: String? = nil,
            userType: Lithic.AccountHolderResponse.UserType? = nil,
            verificationApplication: Lithic.VerificationApplication? = nil,
            individual: Lithic.EntityIndividual? = nil,
            businessEntity: Lithic.KybBusinessEntity? = nil,
            beneficialOwnerIndividuals: [Lithic.EntityIndividual]? = nil,
            controlPerson: Lithic.EntityIndividual? = nil,
            naicsCode: String? = nil,
            natureOfBusiness: String? = nil,
            websiteUrl: String? = nil,
            email: String? = nil,
            phoneNumber: String? = nil,
            status: Lithic.AccountHolderResponse.Status? = nil,
            statusReasons: [Lithic.AccountHolderResponse.StatusReasons]? = nil,
            requiredDocuments: [Lithic.RequiredDocument]? = nil
        ) {
            self.token = token
            self.accountToken = accountToken
            self.businessAccountToken = businessAccountToken
            self.created = created
            self.exemptionType = exemptionType
            self.externalId = externalId
            self.userType = userType
            self.verificationApplication = verificationApplication
            self.individual = individual
            self.businessEntity = businessEntity
            self.beneficialOwnerIndividuals = beneficialOwnerIndividuals
            self.controlPerson = controlPerson
            self.naicsCode = naicsCode
            self.natureOfBusiness = natureOfBusiness
            self.websiteUrl = websiteUrl
            self.email = email
            self.phoneNumber = phoneNumber
            self.status = status
            self.statusReasons = statusReasons
            self.requiredDocuments = requiredDocuments
        }
    }
}

extension Lithic.AccountHolderResponse.ExemptionType {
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

extension Lithic.AccountHolderResponse.UserType {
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

extension Lithic.AccountHolderResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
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
        case .pendingDocument: "PENDING_DOCUMENT"
        case .pendingResubmit: "PENDING_RESUBMIT"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Lithic.AccountHolderResponse.StatusReasons {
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
            case "PRIMARY_BUSINESS_ENTITY_ID_VERIFICATION_FAILURE": .primaryBusinessEntityIdVerificationFailure
            case "PRIMARY_BUSINESS_ENTITY_ADDRESS_VERIFICATION_FAILURE": .primaryBusinessEntityAddressVerificationFailure
            case "PRIMARY_BUSINESS_ENTITY_NAME_VERIFICATION_FAILURE": .primaryBusinessEntityNameVerificationFailure
            case "PRIMARY_BUSINESS_ENTITY_BUSINESS_OFFICERS_NOT_MATCHED": .primaryBusinessEntityBusinessOfficersNotMatched
            case "PRIMARY_BUSINESS_ENTITY_SOS_FILING_INACTIVE": .primaryBusinessEntitySosFilingInactive
            case "PRIMARY_BUSINESS_ENTITY_SOS_NOT_MATCHED": .primaryBusinessEntitySosNotMatched
            case "PRIMARY_BUSINESS_ENTITY_CMRA_FAILURE": .primaryBusinessEntityCmraFailure
            case "PRIMARY_BUSINESS_ENTITY_WATCHLIST_FAILURE": .primaryBusinessEntityWatchlistFailure
            case "PRIMARY_BUSINESS_ENTITY_REGISTERED_AGENT_FAILURE": .primaryBusinessEntityRegisteredAgentFailure
            case "CONTROL_PERSON_BLOCKLIST_ALERT_FAILURE": .controlPersonBlocklistAlertFailure
            case "CONTROL_PERSON_ID_VERIFICATION_FAILURE": .controlPersonIdVerificationFailure
            case "CONTROL_PERSON_DOB_VERIFICATION_FAILURE": .controlPersonDobVerificationFailure
            case "CONTROL_PERSON_NAME_VERIFICATION_FAILURE": .controlPersonNameVerificationFailure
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
        case .primaryBusinessEntityIdVerificationFailure: "PRIMARY_BUSINESS_ENTITY_ID_VERIFICATION_FAILURE"
        case .primaryBusinessEntityAddressVerificationFailure: "PRIMARY_BUSINESS_ENTITY_ADDRESS_VERIFICATION_FAILURE"
        case .primaryBusinessEntityNameVerificationFailure: "PRIMARY_BUSINESS_ENTITY_NAME_VERIFICATION_FAILURE"
        case .primaryBusinessEntityBusinessOfficersNotMatched: "PRIMARY_BUSINESS_ENTITY_BUSINESS_OFFICERS_NOT_MATCHED"
        case .primaryBusinessEntitySosFilingInactive: "PRIMARY_BUSINESS_ENTITY_SOS_FILING_INACTIVE"
        case .primaryBusinessEntitySosNotMatched: "PRIMARY_BUSINESS_ENTITY_SOS_NOT_MATCHED"
        case .primaryBusinessEntityCmraFailure: "PRIMARY_BUSINESS_ENTITY_CMRA_FAILURE"
        case .primaryBusinessEntityWatchlistFailure: "PRIMARY_BUSINESS_ENTITY_WATCHLIST_FAILURE"
        case .primaryBusinessEntityRegisteredAgentFailure: "PRIMARY_BUSINESS_ENTITY_REGISTERED_AGENT_FAILURE"
        case .controlPersonBlocklistAlertFailure: "CONTROL_PERSON_BLOCKLIST_ALERT_FAILURE"
        case .controlPersonIdVerificationFailure: "CONTROL_PERSON_ID_VERIFICATION_FAILURE"
        case .controlPersonDobVerificationFailure: "CONTROL_PERSON_DOB_VERIFICATION_FAILURE"
        case .controlPersonNameVerificationFailure: "CONTROL_PERSON_NAME_VERIFICATION_FAILURE"
        case .other(let value): value
        }
    }
}

extension Lithic.AccountHolderResponse {
    public enum ExemptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizedUser
        case prepaidCardUser
        case other(String)
    }
}

extension Lithic.AccountHolderResponse {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case other(String)
    }
}

extension Lithic.AccountHolderResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pendingDocument
        case pendingResubmit
        case rejected
        case other(String)
    }
}

extension Lithic.AccountHolderResponse {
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
        case primaryBusinessEntityIdVerificationFailure
        case primaryBusinessEntityAddressVerificationFailure
        case primaryBusinessEntityNameVerificationFailure
        case primaryBusinessEntityBusinessOfficersNotMatched
        case primaryBusinessEntitySosFilingInactive
        case primaryBusinessEntitySosNotMatched
        case primaryBusinessEntityCmraFailure
        case primaryBusinessEntityWatchlistFailure
        case primaryBusinessEntityRegisteredAgentFailure
        case controlPersonBlocklistAlertFailure
        case controlPersonIdVerificationFailure
        case controlPersonDobVerificationFailure
        case controlPersonNameVerificationFailure
        case other(String)
    }
}
