public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts2.V1.Simulate.AccountHolders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnrollmentDocumentReview: EnrollmentDocumentReview.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create) async throws(Lithic.Failure) -> Lithic.Document
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview: HTTP.Interface {}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/simulate/account_holders/enrollment_document_review"
        HTTP.Body.json(LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.self)
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview {
    public enum Request {}
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var documentUploadToken: String
        public var status: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.Status
        public var statusReason: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.StatusReason?
        public var acceptedEntityStatusReasons: [String]?

        public init(
            documentUploadToken: String,
            status: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.Status,
            statusReason: LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.StatusReason? = nil,
            acceptedEntityStatusReasons: [String]? = nil
        ) {
            self.documentUploadToken = documentUploadToken
            self.status = status
            self.statusReason = statusReason
            self.acceptedEntityStatusReasons = acceptedEntityStatusReasons
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UPLOADED": .uploaded
            case "ACCEPTED": .accepted
            case "REJECTED": .rejected
            case "PARTIAL_APPROVAL": .partialApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uploaded: "UPLOADED"
        case .accepted: "ACCEPTED"
        case .rejected: "REJECTED"
        case .partialApproval: "PARTIAL_APPROVAL"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create.StatusReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOCUMENT_MISSING_REQUIRED_DATA": .documentMissingRequiredData
            case "DOCUMENT_UPLOAD_TOO_BLURRY": .documentUploadTooBlurry
            case "FILE_SIZE_TOO_LARGE": .fileSizeTooLarge
            case "INVALID_DOCUMENT_TYPE": .invalidDocumentType
            case "INVALID_DOCUMENT_UPLOAD": .invalidDocumentUpload
            case "INVALID_ENTITY": .invalidEntity
            case "DOCUMENT_EXPIRED": .documentExpired
            case "DOCUMENT_ISSUED_GREATER_THAN_30_DAYS": .documentIssuedGreaterThan30Days
            case "DOCUMENT_TYPE_NOT_SUPPORTED": .documentTypeNotSupported
            case "UNKNOWN_FAILURE_REASON": .unknownFailureReason
            case "UNKNOWN_ERROR": .unknownError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .documentMissingRequiredData: "DOCUMENT_MISSING_REQUIRED_DATA"
        case .documentUploadTooBlurry: "DOCUMENT_UPLOAD_TOO_BLURRY"
        case .fileSizeTooLarge: "FILE_SIZE_TOO_LARGE"
        case .invalidDocumentType: "INVALID_DOCUMENT_TYPE"
        case .invalidDocumentUpload: "INVALID_DOCUMENT_UPLOAD"
        case .invalidEntity: "INVALID_ENTITY"
        case .documentExpired: "DOCUMENT_EXPIRED"
        case .documentIssuedGreaterThan30Days: "DOCUMENT_ISSUED_GREATER_THAN_30_DAYS"
        case .documentTypeNotSupported: "DOCUMENT_TYPE_NOT_SUPPORTED"
        case .unknownFailureReason: "UNKNOWN_FAILURE_REASON"
        case .unknownError: "UNKNOWN_ERROR"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uploaded
        case accepted
        case rejected
        case partialApproval
        case other(String)
    }
}

extension LithicContracts2.V1.Simulate.AccountHolders.EnrollmentDocumentReview.Request.Create {
    public enum StatusReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case documentMissingRequiredData
        case documentUploadTooBlurry
        case fileSizeTooLarge
        case invalidDocumentType
        case invalidDocumentUpload
        case invalidEntity
        case documentExpired
        case documentIssuedGreaterThan30Days
        case documentTypeNotSupported
        case unknownFailureReason
        case unknownError
        case other(String)
    }
}
