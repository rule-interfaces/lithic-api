public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Lithic_Types

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResponderEndpoints: ResponderEndpoints.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LithicContracts2.V1.ResponderEndpoints.Request.GetQuery) async throws(Lithic.Failure) -> LithicContracts2.V1.ResponderEndpoints.Reply.Get
            func create(_ request: LithicContracts2.V1.ResponderEndpoints.Request.Create) async throws(Lithic.Failure) -> LithicContracts2.V1.ResponderEndpoints.Reply.Create
            func delete(_ query: LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts2.V1.ResponderEndpoints: HTTP.Interface {}

extension LithicContracts2.V1.ResponderEndpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/responder_endpoints"
        HTTP.Query.form(LithicContracts2.V1.ResponderEndpoints.Request.GetQuery.self)
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responder_endpoints"
        HTTP.Body.json(LithicContracts2.V1.ResponderEndpoints.Request.Create.self)
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/responder_endpoints"
        HTTP.Query.form(LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery.self)
    }
}

extension LithicContracts2.V1.ResponderEndpoints {
    public enum Request {}
}

extension LithicContracts2.V1.ResponderEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: LithicContracts2.V1.ResponderEndpoints.Request.GetQuery.TypeValue

        public init(type: LithicContracts2.V1.ResponderEndpoints.Request.GetQuery.TypeValue) {
            self.type = type
        }
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: LithicContracts2.V1.ResponderEndpoints.Request.Create.TypeValue?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(type: LithicContracts2.V1.ResponderEndpoints.Request.Create.TypeValue? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.type = type
            self.url = url
        }
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var type: LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery.TypeValue

        public init(type: LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery.TypeValue) {
            self.type = type
        }
    }
}

extension LithicContracts2.V1.ResponderEndpoints {
    public enum Reply {}
}

extension LithicContracts2.V1.ResponderEndpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var enrolled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(enrolled: Bool? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.enrolled = enrolled
            self.url = url
        }
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enrolled: Bool?

        public init(enrolled: Bool? = nil) {
            self.enrolled = enrolled
        }
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.ResponderEndpoints.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authStreamAccess = "AUTH_STREAM_ACCESS"
        case threeDsDecisioning = "THREE_DS_DECISIONING"
        case tokenizationDecisioning = "TOKENIZATION_DECISIONING"
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_STREAM_ACCESS": .authStreamAccess
            case "THREE_DS_DECISIONING": .threeDsDecisioning
            case "TOKENIZATION_DECISIONING": .tokenizationDecisioning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authStreamAccess: "AUTH_STREAM_ACCESS"
        case .threeDsDecisioning: "THREE_DS_DECISIONING"
        case .tokenizationDecisioning: "TOKENIZATION_DECISIONING"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authStreamAccess
        case threeDsDecisioning
        case tokenizationDecisioning
        case other(String)
    }
}

extension LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery.TypeValue {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.ResponderEndpoints.Request.DeleteQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authStreamAccess = "AUTH_STREAM_ACCESS"
        case threeDsDecisioning = "THREE_DS_DECISIONING"
        case tokenizationDecisioning = "TOKENIZATION_DECISIONING"
    }
}
