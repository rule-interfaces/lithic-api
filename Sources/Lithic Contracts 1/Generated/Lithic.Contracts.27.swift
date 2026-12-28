public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fraud: Fraud.Interface, Sendable {
        public protocol Interface {
            var transactions: LithicContracts1.V1.Fraud.Transactions { get }
        }
    }
}

extension LithicContracts1.V1.Fraud: HTTP.Interface {}
