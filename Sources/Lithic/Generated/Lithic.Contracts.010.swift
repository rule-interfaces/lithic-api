public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var authRules: LithicContracts.API.V2.AuthRules { get }
            var disputes: LithicContracts.API.V2.Disputes { get }
        }
    }
}

extension LithicContracts.API.V2: HTTP.Interface {}
