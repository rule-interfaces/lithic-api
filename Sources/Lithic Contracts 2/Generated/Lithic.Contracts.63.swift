public import Coder
public import HTTP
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
    public struct Transfer: Transfer.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.Transfer.Request.Create) async throws(Lithic.Failure) -> Lithic.Transfer
        }
    }
}

extension LithicContracts2.V1.Transfer: HTTP.Interface {}

extension LithicContracts2.V1.Transfer.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transfer"
        HTTP.Body.json(LithicContracts2.V1.Transfer.Request.Create.self)
    }
}

extension LithicContracts2.V1.Transfer {
    public enum Request {}
}

extension LithicContracts2.V1.Transfer.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var from: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var to: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memo: String?
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            amount: Int64,
            from: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            to: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memo: String? = nil,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.amount = amount
            self.from = from
            self.to = to
            self.memo = memo
            self.token = token
        }
    }
}
