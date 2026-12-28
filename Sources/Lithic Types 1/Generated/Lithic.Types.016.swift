public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEvidence: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var uploadStatus: Lithic.DisputeEvidence.UploadStatus
        public var downloadUrl: String?
        public var filename: String?
        public var uploadUrl: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            uploadStatus: Lithic.DisputeEvidence.UploadStatus,
            downloadUrl: String? = nil,
            filename: String? = nil,
            uploadUrl: String? = nil
        ) {
            self.created = created
            self.disputeToken = disputeToken
            self.token = token
            self.uploadStatus = uploadStatus
            self.downloadUrl = downloadUrl
            self.filename = filename
            self.uploadUrl = uploadUrl
        }
    }
}

extension Lithic.DisputeEvidence.UploadStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETED": .deleted
            case "ERROR": .error
            case "PENDING": .pending
            case "REJECTED": .rejected
            case "UPLOADED": .uploaded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleted: "DELETED"
        case .error: "ERROR"
        case .pending: "PENDING"
        case .rejected: "REJECTED"
        case .uploaded: "UPLOADED"
        case .other(let value): value
        }
    }
}

extension Lithic.DisputeEvidence {
    public enum UploadStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleted
        case error
        case pending
        case rejected
        case uploaded
        case other(String)
    }
}
