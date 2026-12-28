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
public import Lithic_Types_2

extension LithicContracts2.V1.TransactionMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CasesValue: CasesValue.Interface, Sendable {
        public protocol Interface {
            var activity: LithicContracts2.V1.TransactionMonitoring.CasesValue.Activity { get }
            var transactions: LithicContracts2.V1.TransactionMonitoring.CasesValue.Transactions { get }
            var cards: LithicContracts2.V1.TransactionMonitoring.CasesValue.Cards { get }
            var comments: LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments { get }
            var files: LithicContracts2.V1.TransactionMonitoring.CasesValue.Files { get }
            func list(_ query: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts2.V1.TransactionMonitoring.CasesValue.Reply.List
            func get(caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.MonitoringCase
            func update(
                caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update
            ) async throws(Lithic.Failure) -> Lithic.MonitoringCase
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue: HTTP.Interface {}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction_monitoring/cases"
        HTTP.Query.form(LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue {
    public enum Request {}
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.Status?
        public var assignee: String?
        public var ruleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sortBy: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.SortBy?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?

        public init(
            queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.Status? = nil,
            assignee: String? = nil,
            ruleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sortBy: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.SortBy? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageSize: Int64? = nil
        ) {
            self.queueToken = queueToken
            self.status = status
            self.assignee = assignee
            self.ruleToken = ruleToken
            self.transactionToken = transactionToken
            self.cardToken = cardToken
            self.accountToken = accountToken
            self.entityToken = entityToken
            self.sortBy = sortBy
            self.begin = begin
            self.end = end
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
            self.pageSize = pageSize
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Status?
        public var title: String?
        public var assignee: String?
        public var resolution: String?
        public var resolutionNotes: String?
        public var tags: [String: String]?
        public var priority: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Priority?
        public var slaDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var actorToken: String?

        public init(
            status: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Status? = nil,
            title: String? = nil,
            assignee: String? = nil,
            resolution: String? = nil,
            resolutionNotes: String? = nil,
            tags: [String: String]? = nil,
            priority: LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Priority? = nil,
            slaDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            actorToken: String? = nil
        ) {
            self.status = status
            self.title = title
            self.assignee = assignee
            self.resolution = resolution
            self.resolutionNotes = resolutionNotes
            self.tags = tags
            self.priority = priority
            self.slaDeadline = slaDeadline
            self.actorToken = actorToken
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue {
    public enum Reply {}
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.MonitoringCase]
        public var hasMore: Bool

        public init(data: [Lithic.MonitoringCase], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open = "OPEN"
        case assigned = "ASSIGNED"
        case inReview = "IN_REVIEW"
        case escalated = "ESCALATED"
        case resolved = "RESOLVED"
        case closed = "CLOSED"
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAsc = "CREATED_ASC"
        case createdDesc = "CREATED_DESC"
        case priorityDesc = "PRIORITY_DESC"
        case priorityAsc = "PRIORITY_ASC"
        case statusDesc = "STATUS_DESC"
        case statusAsc = "STATUS_ASC"
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Status {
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

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update.Priority {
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

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update {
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

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Request.Update {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
