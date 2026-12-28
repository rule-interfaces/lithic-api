public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts2.V1.Simulate.AccountHolders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnrollmentReview: EnrollmentReview.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create) async throws(Lithic.Failure) -> Lithic.AccountHolderResponse
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/account_holders/enrollment_review"
        HTTP.Body.json(LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountHolderToken: String?
        public var status: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.Status?
        public var statusReasons: [LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.StatusReasons]?

        public init(
            accountHolderToken: String? = nil,
            status: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.Status? = nil,
            statusReasons: [LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.StatusReasons]? = nil
        ) {
            self.accountHolderToken = accountHolderToken
            self.status = status
            self.statusReasons = statusReasons
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "REJECTED": .rejected
            case "PENDING_REVIEW": .pendingReview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .rejected: "REJECTED"
        case .pendingReview: "PENDING_REVIEW"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create.StatusReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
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
            case "BENEFICIAL_OWNER_INDIVIDUAL_DOB_VERIFICATION_FAILURE": .beneficialOwnerIndividualDobVerificationFailure
            case "BENEFICIAL_OWNER_INDIVIDUAL_BLOCKLIST_ALERT_FAILURE": .beneficialOwnerIndividualBlocklistAlertFailure
            case "BENEFICIAL_OWNER_INDIVIDUAL_ID_VERIFICATION_FAILURE": .beneficialOwnerIndividualIdVerificationFailure
            case "BENEFICIAL_OWNER_INDIVIDUAL_NAME_VERIFICATION_FAILURE": .beneficialOwnerIndividualNameVerificationFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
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
        case .beneficialOwnerIndividualDobVerificationFailure: "BENEFICIAL_OWNER_INDIVIDUAL_DOB_VERIFICATION_FAILURE"
        case .beneficialOwnerIndividualBlocklistAlertFailure: "BENEFICIAL_OWNER_INDIVIDUAL_BLOCKLIST_ALERT_FAILURE"
        case .beneficialOwnerIndividualIdVerificationFailure: "BENEFICIAL_OWNER_INDIVIDUAL_ID_VERIFICATION_FAILURE"
        case .beneficialOwnerIndividualNameVerificationFailure: "BENEFICIAL_OWNER_INDIVIDUAL_NAME_VERIFICATION_FAILURE"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case rejected
        case pendingReview
        case other(String)
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentReview.Request.Create {
    public enum StatusReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case beneficialOwnerIndividualDobVerificationFailure
        case beneficialOwnerIndividualBlocklistAlertFailure
        case beneficialOwnerIndividualIdVerificationFailure
        case beneficialOwnerIndividualNameVerificationFailure
        case other(String)
    }
}
