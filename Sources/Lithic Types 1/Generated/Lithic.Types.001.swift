public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Document: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var documentType: Lithic.Document.DocumentType
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var requiredDocumentUploads: [Lithic.Document.RequiredDocumentUploads]

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            documentType: Lithic.Document.DocumentType,
            entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            requiredDocumentUploads: [Lithic.Document.RequiredDocumentUploads]
        ) {
            self.token = token
            self.accountHolderToken = accountHolderToken
            self.documentType = documentType
            self.entityToken = entityToken
            self.requiredDocumentUploads = requiredDocumentUploads
        }
    }
}

extension Lithic.Document.DocumentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRIVERS_LICENSE": .driversLicense
            case "PASSPORT": .passport
            case "PASSPORT_CARD": .passportCard
            case "EIN_LETTER": .einLetter
            case "TAX_RETURN": .taxReturn
            case "OPERATING_AGREEMENT": .operatingAgreement
            case "CERTIFICATE_OF_FORMATION": .certificateOfFormation
            case "CERTIFICATE_OF_GOOD_STANDING": .certificateOfGoodStanding
            case "ARTICLES_OF_INCORPORATION": .articlesOfIncorporation
            case "ARTICLES_OF_ORGANIZATION": .articlesOfOrganization
            case "BYLAWS": .bylaws
            case "GOVERNMENT_BUSINESS_LICENSE": .governmentBusinessLicense
            case "PARTNERSHIP_AGREEMENT": .partnershipAgreement
            case "SS4_FORM": .ss4Form
            case "BANK_STATEMENT": .bankStatement
            case "UTILITY_BILL_STATEMENT": .utilityBillStatement
            case "SSN_CARD": .ssnCard
            case "ITIN_LETTER": .itinLetter
            case "FINCEN_BOI_REPORT": .fincenBoiReport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .driversLicense: "DRIVERS_LICENSE"
        case .passport: "PASSPORT"
        case .passportCard: "PASSPORT_CARD"
        case .einLetter: "EIN_LETTER"
        case .taxReturn: "TAX_RETURN"
        case .operatingAgreement: "OPERATING_AGREEMENT"
        case .certificateOfFormation: "CERTIFICATE_OF_FORMATION"
        case .certificateOfGoodStanding: "CERTIFICATE_OF_GOOD_STANDING"
        case .articlesOfIncorporation: "ARTICLES_OF_INCORPORATION"
        case .articlesOfOrganization: "ARTICLES_OF_ORGANIZATION"
        case .bylaws: "BYLAWS"
        case .governmentBusinessLicense: "GOVERNMENT_BUSINESS_LICENSE"
        case .partnershipAgreement: "PARTNERSHIP_AGREEMENT"
        case .ss4Form: "SS4_FORM"
        case .bankStatement: "BANK_STATEMENT"
        case .utilityBillStatement: "UTILITY_BILL_STATEMENT"
        case .ssnCard: "SSN_CARD"
        case .itinLetter: "ITIN_LETTER"
        case .fincenBoiReport: "FINCEN_BOI_REPORT"
        case .other(let value): value
        }
    }
}

extension Lithic.Document.RequiredDocumentUploads.ImageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FRONT": .front
            case "BACK": .back
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .front: "FRONT"
        case .back: "BACK"
        case .other(let value): value
        }
    }
}

extension Lithic.Document.RequiredDocumentUploads.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "REJECTED": .rejected
            case "PENDING_UPLOAD": .pendingUpload
            case "UPLOADED": .uploaded
            case "PARTIAL_APPROVAL": .partialApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .rejected: "REJECTED"
        case .pendingUpload: "PENDING_UPLOAD"
        case .uploaded: "UPLOADED"
        case .partialApproval: "PARTIAL_APPROVAL"
        case .other(let value): value
        }
    }
}

extension Lithic.Document.RequiredDocumentUploads.StatusReasons {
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

extension Lithic.Document.RequiredDocumentUploads {
    public enum ImageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case front
        case back
        case other(String)
    }
}

extension Lithic.Document.RequiredDocumentUploads {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case rejected
        case pendingUpload
        case uploaded
        case partialApproval
        case other(String)
    }
}

extension Lithic.Document.RequiredDocumentUploads {
    public enum StatusReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Lithic.Document {
    public enum DocumentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case driversLicense
        case passport
        case passportCard
        case einLetter
        case taxReturn
        case operatingAgreement
        case certificateOfFormation
        case certificateOfGoodStanding
        case articlesOfIncorporation
        case articlesOfOrganization
        case bylaws
        case governmentBusinessLicense
        case partnershipAgreement
        case ss4Form
        case bankStatement
        case utilityBillStatement
        case ssnCard
        case itinLetter
        case fincenBoiReport
        case other(String)
    }
}

extension Lithic.Document {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredDocumentUploads: Hashable, Sendable, JSON.Coded {
        public var imageType: Lithic.Document.RequiredDocumentUploads.ImageType
        public var status: Lithic.Document.RequiredDocumentUploads.Status
        public var statusReasons: [Lithic.Document.RequiredDocumentUploads.StatusReasons]
        public var uploadUrl: String
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var acceptedEntityStatusReasons: [String]
        public var rejectedEntityStatusReasons: [String]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            imageType: Lithic.Document.RequiredDocumentUploads.ImageType,
            status: Lithic.Document.RequiredDocumentUploads.Status,
            statusReasons: [Lithic.Document.RequiredDocumentUploads.StatusReasons],
            uploadUrl: String,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            acceptedEntityStatusReasons: [String],
            rejectedEntityStatusReasons: [String],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.imageType = imageType
            self.status = status
            self.statusReasons = statusReasons
            self.uploadUrl = uploadUrl
            self.token = token
            self.acceptedEntityStatusReasons = acceptedEntityStatusReasons
            self.rejectedEntityStatusReasons = rejectedEntityStatusReasons
            self.created = created
            self.updated = updated
        }
    }
}
