public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthStream: AuthStream.Interface, Sendable {
        public protocol Interface {
            var secret: LithicContracts1.V1.AuthStream.Secret { get }
        }
    }
}

extension LithicContracts1.V1.AuthStream: HTTP.Interface {}
