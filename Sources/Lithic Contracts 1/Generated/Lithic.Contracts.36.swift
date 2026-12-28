public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts1.V1.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            func list(eventToken: String, _ query: LithicContracts1.V1.Events.Attempts.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.Events.Attempts.Reply.List
        }
    }
}

extension LithicContracts1.V1.Events.Attempts: HTTP.Interface {}

extension LithicContracts1.V1.Events.Attempts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/events"
        \.eventToken
        "attempts"
        HTTP.Query.form(LithicContracts1.V1.Events.Attempts.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.Events.Attempts {
    public enum Request {}
}

extension LithicContracts1.V1.Events.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: LithicContracts1.V1.Events.Attempts.Request.ListQuery.Status?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            status: LithicContracts1.V1.Events.Attempts.Request.ListQuery.Status? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.status = status
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.Events.Attempts {
    public enum Reply {}
}

extension LithicContracts1.V1.Events.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.MessageAttempt]
        public var hasMore: Bool

        public init(data: [Lithic.MessageAttempt], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.Events.Attempts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.Events.Attempts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case failed = "FAILED"
        case pending = "PENDING"
        case sending = "SENDING"
        case success = "SUCCESS"
    }
}
