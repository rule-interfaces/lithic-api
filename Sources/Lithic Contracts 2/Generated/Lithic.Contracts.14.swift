public import Coder
import Form_IETF_RFC_4122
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
public import Lithic_Types_2

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Holds: Holds.Interface, Sendable {
        public protocol Interface {
            func get(holdToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.HoldTransaction
            func void(holdToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts2.V1.Holds.Request.Void) async throws(Lithic.Failure) -> Lithic.HoldTransaction
        }
    }
}

extension LithicContracts2.V1.Holds: HTTP.Interface {}

extension LithicContracts2.V1.Holds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/holds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.Holds.Void: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/holds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "void"
        HTTP.Body.json(LithicContracts2.V1.Holds.Request.Void.self)
    }
}

extension LithicContracts2.V1.Holds {
    public enum Request {}
}

extension LithicContracts2.V1.Holds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Void: Hashable, Sendable, JSON.Coded {
        public var memo: String?

        public init(memo: String? = nil) {
            self.memo = memo
        }
    }
}
