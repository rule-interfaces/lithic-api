public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Lithic_Types

extension LithicContracts1.V1.EmbedValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Card: Card.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LithicContracts1.V1.EmbedValue.Card.Request.GetQuery) async throws(Lithic.Failure) -> String
        }
    }
}

extension LithicContracts1.V1.EmbedValue.Card: HTTP.Interface {}

extension LithicContracts1.V1.EmbedValue.Card.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/embed/card"
        HTTP.Query.form(LithicContracts1.V1.EmbedValue.Card.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Lithic.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Lithic.Failure.refusal)
    }
}

extension LithicContracts1.V1.EmbedValue.Card {
    public enum Request {}
}

extension LithicContracts1.V1.EmbedValue.Card.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var embedRequest: String
        public var hmac: String

        public init(embedRequest: String, hmac: String) {
            self.embedRequest = embedRequest
            self.hmac = hmac
        }
    }
}
