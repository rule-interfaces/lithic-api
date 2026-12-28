public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts2.V1.TransactionMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queues: Queues.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts2.V1.TransactionMonitoring.Queues.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts2.V1.TransactionMonitoring.Queues.Reply.List
            func create(_ request: LithicContracts2.V1.TransactionMonitoring.Queues.Request.Create) async throws(Lithic.Failure) -> Lithic.Queue
            func get(queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.Queue
            func update(queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts2.V1.TransactionMonitoring.Queues.Request.Update) async throws(Lithic.Failure) -> Lithic.Queue
            func delete(queueToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues: HTTP.Interface {}

extension LithicContracts2.V1.TransactionMonitoring.Queues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction_monitoring/queues"
        HTTP.Query.form(LithicContracts2.V1.TransactionMonitoring.Queues.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transaction_monitoring/queues"
        HTTP.Body.json(LithicContracts2.V1.TransactionMonitoring.Queues.Request.Create.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction_monitoring/queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/transaction_monitoring/queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts2.V1.TransactionMonitoring.Queues.Request.Update.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/transaction_monitoring/queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues {
    public enum Request {}
}

extension LithicContracts2.V1.TransactionMonitoring.Queues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?

        public init(startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, pageSize: Int64? = nil) {
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
            self.pageSize = pageSize
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var allowedResolutions: [String]?

        public init(name: String, description: String? = nil, allowedResolutions: [String]? = nil) {
            self.name = name
            self.description = description
            self.allowedResolutions = allowedResolutions
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var allowedResolutions: [String]?

        public init(name: String? = nil, description: String? = nil, allowedResolutions: [String]? = nil) {
            self.name = name
            self.description = description
            self.allowedResolutions = allowedResolutions
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.Queues {
    public enum Reply {}
}

extension LithicContracts2.V1.TransactionMonitoring.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.Queue]
        public var hasMore: Bool

        public init(data: [Lithic.Queue], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
