public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderVerificationApplication: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Lithic.AccountHolderVerificationApplication.Status?
        public var statusReasons: [Lithic.AccountHolderVerificationApplication.StatusReasons]?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Lithic.AccountHolderVerificationApplication.Status? = nil,
            statusReasons: [Lithic.AccountHolderVerificationApplication.StatusReasons]? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.created = created
            self.status = status
            self.statusReasons = statusReasons
            self.updated = updated
        }
    }
}

extension Lithic.AccountHolderVerificationApplication.Status {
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

extension Lithic.AccountHolderVerificationApplication.StatusReasons {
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

extension Lithic.AccountHolderVerificationApplication {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pendingReview
        case pendingDocument
        case pendingResubmit
        case rejected
        case other(String)
    }
}

extension Lithic.AccountHolderVerificationApplication {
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
