public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lithic_Types

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Lithic.Failure) -> LithicContracts2.V1.Status.Reply.Get
        }
    }
}

extension LithicContracts2.V1.Status: HTTP.Interface {}

extension LithicContracts2.V1.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/status"
    }
}

extension LithicContracts2.V1.Status {
    public enum Reply {}
}

extension LithicContracts2.V1.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
