public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThreeDsDecisioning: ThreeDsDecisioning.Interface, Sendable {
        public protocol Interface {
            var simulate: LithicContracts2.V1.ThreeDsDecisioning.Simulate { get }
            var secret: LithicContracts2.V1.ThreeDsDecisioning.Secret { get }
            var challengeResponse: LithicContracts2.V1.ThreeDsDecisioning.ChallengeResponse { get }
        }
    }
}

extension LithicContracts2.V1.ThreeDsDecisioning: HTTP.Interface {}
