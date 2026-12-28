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
    public struct File: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var status: Lithic.File.Status
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var mimeType: String?
        public var sizeBytes: Int64?
        public var uploadUrl: String?
        public var uploadUrlExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uploadConstraints: Lithic.UploadConstraints?
        public var downloadUrl: String?
        public var downloadUrlExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var failureReason: String?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            status: Lithic.File.Status,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mimeType: String? = nil,
            sizeBytes: Int64? = nil,
            uploadUrl: String? = nil,
            uploadUrlExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uploadConstraints: Lithic.UploadConstraints? = nil,
            downloadUrl: String? = nil,
            downloadUrlExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failureReason: String? = nil
        ) {
            self.token = token
            self.name = name
            self.status = status
            self.created = created
            self.updated = updated
            self.mimeType = mimeType
            self.sizeBytes = sizeBytes
            self.uploadUrl = uploadUrl
            self.uploadUrlExpires = uploadUrlExpires
            self.uploadConstraints = uploadConstraints
            self.downloadUrl = downloadUrl
            self.downloadUrlExpires = downloadUrlExpires
            self.failureReason = failureReason
        }
    }
}

extension Lithic.File.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "READY": .ready
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .ready: "READY"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Lithic.File {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ready
        case rejected
        case other(String)
    }
}
