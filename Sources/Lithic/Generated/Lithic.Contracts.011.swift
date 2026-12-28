public import HTTP
public import HTTP_Router_Interface
public import Interface
import Lithic_Contracts_1
import Lithic_Contracts_2
import Lithic_Contracts_3

extension LithicContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: LithicContracts.API.V1 { get }
            var v2: LithicContracts.API.V2 { get }
        }
    }
}

extension LithicContracts.API: HTTP.Interface {}
