public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts2.V1.ThreeDsDecisioning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            var enterOtp: LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp { get }
        }
    }
}

extension LithicContracts2.V1.ThreeDsDecisioning.Simulate: HTTP.Interface {}
