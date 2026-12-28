public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Lithic_Types

extension LithicContracts1.V1.AuthStream.Secret {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts1.V1.AuthStream.Secret.Rotate: HTTP.Interface {}

extension LithicContracts1.V1.AuthStream.Secret.Rotate.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/auth_stream/secret/rotate"
    }
}
