public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts1.V1.CreditProducts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExtendedCredit: ExtendedCredit.Interface, Sendable {
        public protocol Interface {
            func get(creditProductToken: String) async throws(Lithic.Failure) -> Lithic.ExtendedCredit
        }
    }
}

extension LithicContracts1.V1.CreditProducts.ExtendedCredit: HTTP.Interface {}

extension LithicContracts1.V1.CreditProducts.ExtendedCredit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/credit_products"
        \.creditProductToken
        "extended_credit"
    }
}
