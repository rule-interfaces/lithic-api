public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lithic_Types

extension LithicContracts1.V1.EventSubscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            var rotate: LithicContracts1.V1.EventSubscriptions.Secret.Rotate { get }
            func get(eventSubscriptionToken: String) async throws(Lithic.Failure) -> LithicContracts1.V1.EventSubscriptions.Secret.Reply.Get
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Secret: HTTP.Interface {}

extension LithicContracts1.V1.EventSubscriptions.Secret.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/event_subscriptions"
        \.eventSubscriptionToken
        "secret"
    }
}

extension LithicContracts1.V1.EventSubscriptions.Secret {
    public enum Reply {}
}

extension LithicContracts1.V1.EventSubscriptions.Secret.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var secret: String?

        public init(secret: String? = nil) {
            self.secret = secret
        }
    }
}

extension LithicContracts1.V1.EventSubscriptions.Secret.Reply.Get: Swift.CustomReflectable {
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
