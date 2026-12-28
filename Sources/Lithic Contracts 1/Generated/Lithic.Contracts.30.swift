public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts1.V1.Transactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var enhancedCommercialData: LithicContracts1.V1.Transactions.Events.EnhancedCommercialData { get }
        }
    }
}

extension LithicContracts1.V1.Transactions.Events: HTTP.Interface {}
