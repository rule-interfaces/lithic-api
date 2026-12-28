public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountHolders: AccountHolders.Interface, Sendable {
        public protocol Interface {
            var documents: LithicContracts1.V1.AccountHolders.Documents { get }
            var entities: LithicContracts1.V1.AccountHolders.Entities { get }
            func list(_ query: LithicContracts1.V1.AccountHolders.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.AccountHolders.Reply.List
            func create(_ request: LithicContracts1.V1.AccountHolders.Request.CreateBody) async throws(Lithic.Failure) -> LithicContracts1.V1.AccountHolders.Reply.Create
            func get(accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.AccountHolder
            func update(
                accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.AccountHolders.Request.UpdateBody
            ) async throws(Lithic.Failure) -> LithicContracts1.V1.AccountHolders.Reply.Update
        }
    }
}

extension LithicContracts1.V1.AccountHolders: HTTP.Interface {}

extension LithicContracts1.V1.AccountHolders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account_holders"
        HTTP.Query.form(LithicContracts1.V1.AccountHolders.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.AccountHolders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account_holders"
        HTTP.Body.json(LithicContracts1.V1.AccountHolders.Request.CreateBody.self)
    }
}

extension LithicContracts1.V1.AccountHolders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account_holders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.AccountHolders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/account_holders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts1.V1.AccountHolders.Request.UpdateBody.self)
    }
}

extension LithicContracts1.V1.AccountHolders {
    public enum Request {}
}

extension LithicContracts1.V1.AccountHolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var externalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var limit: Int64?
        public var firstName: String?
        public var lastName: String?
        public var legalBusinessName: String?
        public var phoneNumber: String?
        public var email: String?
        public var endingBefore: String?
        public var startingAfter: String?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            externalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            limit: Int64? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            legalBusinessName: String? = nil,
            phoneNumber: String? = nil,
            email: String? = nil,
            endingBefore: String? = nil,
            startingAfter: String? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.externalId = externalId
            self.limit = limit
            self.firstName = firstName
            self.lastName = lastName
            self.legalBusinessName = legalBusinessName
            self.phoneNumber = phoneNumber
            self.email = email
            self.endingBefore = endingBefore
            self.startingAfter = startingAfter
            self.begin = begin
            self.end = end
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case kyb(Lithic.Kyb)
        indirect case kybDelegated(Lithic.KybDelegated)
        indirect case kyc(Lithic.Kyc)
        indirect case kycExempt(Lithic.KycExempt)
        case other(JSON)
    }
}

extension LithicContracts1.V1.AccountHolders.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case kybPatchRequest(Lithic.KybPatchRequest)
        indirect case kycPatchRequest(Lithic.KycPatchRequest)
        indirect case patchRequest(Lithic.PatchRequest)
        case other(JSON)
    }
}

extension LithicContracts1.V1.AccountHolders {
    public enum Reply {}
}

extension LithicContracts1.V1.AccountHolders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.AccountHolder]
        public var hasMore: Bool

        public init(data: [Lithic.AccountHolder], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: LithicContracts1.V1.AccountHolders.Reply.Create.Status
        public var statusReasons: [LithicContracts1.V1.AccountHolders.Reply.Create.StatusReasons]
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var externalId: String?
        public var requiredDocuments: [Lithic.RequiredDocument]?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: LithicContracts1.V1.AccountHolders.Reply.Create.Status,
            statusReasons: [LithicContracts1.V1.AccountHolders.Reply.Create.StatusReasons],
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalId: String? = nil,
            requiredDocuments: [Lithic.RequiredDocument]? = nil
        ) {
            self.accountToken = accountToken
            self.status = status
            self.statusReasons = statusReasons
            self.token = token
            self.created = created
            self.externalId = externalId
            self.requiredDocuments = requiredDocuments
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case kybKycPatchResponse(Lithic.KybKycPatchResponse)
        indirect case patchResponse(Lithic.PatchResponse)
        case other(JSON)
    }
}

extension LithicContracts1.V1.AccountHolders.Request.CreateBody {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["workflow"] == .string("KYC_EXEMPT") { return .kycExempt(try Lithic.KycExempt.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["beneficial_owner_individuals", "business_entity", "control_person", "nature_of_business", "tos_timestamp", "workflow"]) {
                    return .kyb(try Lithic.Kyb.coder.parse(json: json))
                }
                if json.isObject && Lithic.has(json, ["individual", "tos_timestamp", "workflow"]) { return .kyc(try Lithic.Kyc.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["business_entity"]) { return .kybDelegated(try Lithic.KybDelegated.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .kyb(let value): try Lithic.Kyb.coder.json(value)
                case .kybDelegated(let value): try Lithic.KybDelegated.coder.json(value)
                case .kyc(let value): try Lithic.Kyc.coder.json(value)
                case .kycExempt(let value): try Lithic.KycExempt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LithicContracts1.V1.AccountHolders.Reply.Create.Status {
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

extension LithicContracts1.V1.AccountHolders.Reply.Create.StatusReasons {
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

extension LithicContracts1.V1.AccountHolders.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pendingReview
        case pendingDocument
        case pendingResubmit
        case rejected
        case other(String)
    }
}

extension LithicContracts1.V1.AccountHolders.Reply.Create {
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

extension LithicContracts1.V1.AccountHolders.Request.UpdateBody {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .kybPatchRequest(try Lithic.KybPatchRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .kycPatchRequest(try Lithic.KycPatchRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .patchRequest(try Lithic.PatchRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .kybPatchRequest(let value): try Lithic.KybPatchRequest.coder.json(value)
                case .kycPatchRequest(let value): try Lithic.KycPatchRequest.coder.json(value)
                case .patchRequest(let value): try Lithic.PatchRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LithicContracts1.V1.AccountHolders.Reply.Update {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .kybKycPatchResponse(try Lithic.KybKycPatchResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .patchResponse(try Lithic.PatchResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .kybKycPatchResponse(let value): try Lithic.KybKycPatchResponse.coder.json(value)
                case .patchResponse(let value): try Lithic.PatchResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
