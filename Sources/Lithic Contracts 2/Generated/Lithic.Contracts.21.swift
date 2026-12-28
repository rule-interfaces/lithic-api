public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts2.V1.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settlement: Settlement.Interface, Sendable {
        public protocol Interface {
            var details: LithicContracts2.V1.Reports.Settlement.Details { get }
            var summary: LithicContracts2.V1.Reports.Settlement.Summary { get }
            var networkTotals: LithicContracts2.V1.Reports.Settlement.NetworkTotals { get }
        }
    }
}

extension LithicContracts2.V1.Reports.Settlement: HTTP.Interface {}
