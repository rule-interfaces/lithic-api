public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lithic_Types

extension LithicContracts2.V1.TokenizationDecisioning.Secret {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Lithic.Failure) -> LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Reply.Create
        }
    }
}

extension LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate: HTTP.Interface {}

extension LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenization_decisioning/secret/rotate"
    }
}

extension LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate {
    public enum Reply {}
}

extension LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var secret: String?

        public init(secret: String? = nil) {
            self.secret = secret
        }
    }
}

extension LithicContracts2.V1.TokenizationDecisioning.Secret.Rotate.Reply.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "secret": secret.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
