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
    public struct DigitalCardArt: DigitalCardArt.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts1.V1.DigitalCardArt.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.DigitalCardArt.Reply.List
            func get(digitalCardArtToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.DigitalCardArt
        }
    }
}

extension LithicContracts1.V1.DigitalCardArt: HTTP.Interface {}

extension LithicContracts1.V1.DigitalCardArt.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/digital_card_art"
        HTTP.Query.form(LithicContracts1.V1.DigitalCardArt.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.DigitalCardArt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/digital_card_art"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.DigitalCardArt {
    public enum Request {}
}

extension LithicContracts1.V1.DigitalCardArt.Request {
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

extension LithicContracts1.V1.DigitalCardArt {
    public enum Reply {}
}

extension LithicContracts1.V1.DigitalCardArt.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.DigitalCardArt]
        public var hasMore: Bool

        public init(data: [Lithic.DigitalCardArt], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
