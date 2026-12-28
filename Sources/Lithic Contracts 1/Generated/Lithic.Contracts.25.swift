public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import Lithic_Types

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmbedValue: EmbedValue.Interface, Sendable {
        public protocol Interface {
            var card: LithicContracts1.V1.EmbedValue.Card { get }
            func get(_ query: LithicContracts1.V1.EmbedValue.Request.GetQuery) async throws(Lithic.Failure) -> String
        }
    }
}

extension LithicContracts1.V1.EmbedValue: HTTP.Interface {}

extension LithicContracts1.V1.EmbedValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/embed"
        HTTP.Query.form(LithicContracts1.V1.EmbedValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Lithic.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Lithic.Failure.refusal)
    }
}

extension LithicContracts1.V1.EmbedValue {
    public enum Request {}
}

extension LithicContracts1.V1.EmbedValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var session: String
        public var type: LithicContracts1.V1.EmbedValue.Request.GetQuery.TypeValue
        public var styles: IETF.RFC.`4648`.Base64.Bytes?
        public var configuration: IETF.RFC.`4648`.Base64.Bytes?

        public init(session: String, type: LithicContracts1.V1.EmbedValue.Request.GetQuery.TypeValue, styles: IETF.RFC.`4648`.Base64.Bytes? = nil, configuration: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.session = session
            self.type = type
            self.styles = styles
            self.configuration = configuration
        }
    }
}

extension LithicContracts1.V1.EmbedValue.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.EmbedValue.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pan = "PAN"
        case cvv = "CVV"
        case expMonth = "EXP_MONTH"
        case expYear = "EXP_YEAR"
        case pinSetting = "PIN_SETTING"
    }
}
