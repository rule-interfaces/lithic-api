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
public import Lithic_Types_1

extension LithicContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkPrograms: NetworkPrograms.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts3.V1.NetworkPrograms.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts3.V1.NetworkPrograms.Reply.List
            func get(networkProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.NetworkProgram
        }
    }
}

extension LithicContracts3.V1.NetworkPrograms: HTTP.Interface {}

extension LithicContracts3.V1.NetworkPrograms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/network_programs"
        HTTP.Query.form(LithicContracts3.V1.NetworkPrograms.Request.ListQuery.self)
    }
}

extension LithicContracts3.V1.NetworkPrograms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/network_programs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts3.V1.NetworkPrograms {
    public enum Request {}
}

extension LithicContracts3.V1.NetworkPrograms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(pageSize: Int64? = nil, begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.pageSize = pageSize
            self.begin = begin
            self.end = end
        }
    }
}

extension LithicContracts3.V1.NetworkPrograms {
    public enum Reply {}
}

extension LithicContracts3.V1.NetworkPrograms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.NetworkProgram]
        public var hasMore: Bool

        public init(data: [Lithic.NetworkProgram], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
