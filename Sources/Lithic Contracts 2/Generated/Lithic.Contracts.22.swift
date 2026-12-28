public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            var settlement: LithicContracts2.V1.Reports.Settlement { get }
        }
    }
}

extension LithicContracts2.V1.Reports: HTTP.Interface {}
