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

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CardPrograms: CardPrograms.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts1.V1.CardPrograms.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.CardPrograms.Reply.List
            func get(cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.CardProgram
        }
    }
}

extension LithicContracts1.V1.CardPrograms: HTTP.Interface {}

extension LithicContracts1.V1.CardPrograms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/card_programs"
        HTTP.Query.form(LithicContracts1.V1.CardPrograms.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.CardPrograms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/card_programs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.CardPrograms {
    public enum Request {}
}

extension LithicContracts1.V1.CardPrograms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, pageSize: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.CardPrograms {
    public enum Reply {}
}

extension LithicContracts1.V1.CardPrograms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.CardProgram]
        public var hasMore: Bool

        public init(data: [Lithic.CardProgram], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
