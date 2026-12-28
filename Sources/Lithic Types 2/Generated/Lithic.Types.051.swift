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
    public struct MonitoringCase: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Lithic.MonitoringCase.Status
        public var queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var priority: Lithic.MonitoringCase.Priority
        public var tags: [String: String]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pendingTransactions: Bool
        public var title: String?
        public var assignee: String?
        public var ruleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var resolution: String?
        public var resolutionNotes: String?
        public var slaDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resolved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var collectionStopped: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var entity: Lithic.CaseEntity?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Lithic.MonitoringCase.Status,
            queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            priority: Lithic.MonitoringCase.Priority,
            tags: [String: String],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pendingTransactions: Bool,
            title: String? = nil,
            assignee: String? = nil,
            ruleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            resolution: String? = nil,
            resolutionNotes: String? = nil,
            slaDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resolved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            collectionStopped: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            entity: Lithic.CaseEntity? = nil
        ) {
            self.token = token
            self.status = status
            self.queueToken = queueToken
            self.priority = priority
            self.tags = tags
            self.created = created
            self.updated = updated
            self.pendingTransactions = pendingTransactions
            self.title = title
            self.assignee = assignee
            self.ruleToken = ruleToken
            self.resolution = resolution
            self.resolutionNotes = resolutionNotes
            self.slaDeadline = slaDeadline
            self.resolved = resolved
            self.collectionStopped = collectionStopped
            self.entity = entity
        }
    }
}

extension Lithic.MonitoringCase.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "ASSIGNED": .assigned
            case "IN_REVIEW": .inReview
            case "ESCALATED": .escalated
            case "RESOLVED": .resolved
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .assigned: "ASSIGNED"
        case .inReview: "IN_REVIEW"
        case .escalated: "ESCALATED"
        case .resolved: "RESOLVED"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Lithic.MonitoringCase.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            case "CRITICAL": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .critical: "CRITICAL"
        case .other(let value): value
        }
    }
}

extension Lithic.MonitoringCase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case assigned
        case inReview
        case escalated
        case resolved
        case closed
        case other(String)
    }
}

extension Lithic.MonitoringCase {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
