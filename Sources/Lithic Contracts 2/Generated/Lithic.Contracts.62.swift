public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransactionMonitoring: TransactionMonitoring.Interface, Sendable {
        public protocol Interface {
            var casesValue: LithicContracts2.V1.TransactionMonitoring.CasesValue { get }
            var queues: LithicContracts2.V1.TransactionMonitoring.Queues { get }
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring: HTTP.Interface {}
