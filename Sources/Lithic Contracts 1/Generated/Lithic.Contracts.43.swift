public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreditProducts: CreditProducts.Interface, Sendable {
        public protocol Interface {
            var extendedCredit: LithicContracts1.V1.CreditProducts.ExtendedCredit { get }
            var primeRates: LithicContracts1.V1.CreditProducts.PrimeRates { get }
        }
    }
}

extension LithicContracts1.V1.CreditProducts: HTTP.Interface {}
