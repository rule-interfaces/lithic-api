public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseActivity: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var entryType: Lithic.CaseActivity.EntryType
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actorToken: String?
        public var previousValue: String?
        public var newValue: String?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            entryType: Lithic.CaseActivity.EntryType,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actorToken: String? = nil,
            previousValue: String? = nil,
            newValue: String? = nil
        ) {
            self.token = token
            self.entryType = entryType
            self.created = created
            self.actorToken = actorToken
            self.previousValue = previousValue
            self.newValue = newValue
        }
    }
}

extension Lithic.CaseActivity.EntryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS": .status
            case "TITLE": .title
            case "ASSIGNED_TO": .assignedTo
            case "RESOLUTION_OUTCOME": .resolutionOutcome
            case "RESOLUTION_NOTES": .resolutionNotes
            case "TAGS": .tags
            case "PRIORITY": .priority
            case "COMMENT": .comment
            case "FILE": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .status: "STATUS"
        case .title: "TITLE"
        case .assignedTo: "ASSIGNED_TO"
        case .resolutionOutcome: "RESOLUTION_OUTCOME"
        case .resolutionNotes: "RESOLUTION_NOTES"
        case .tags: "TAGS"
        case .priority: "PRIORITY"
        case .comment: "COMMENT"
        case .file: "FILE"
        case .other(let value): value
        }
    }
}

extension Lithic.CaseActivity {
    public enum EntryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case status
        case title
        case assignedTo
        case resolutionOutcome
        case resolutionNotes
        case tags
        case priority
        case comment
        case file
        case other(String)
    }
}
