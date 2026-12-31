public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_2
public import Lithic_Types

extension Lithic.Path.V1.ThreeDsDecisioning.Simulate {
    public struct EnterOtp: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1.ThreeDsDecisioning.Simulate {
    public var enterOtp: Lithic.Path.V1.ThreeDsDecisioning.Simulate.EnterOtp { .init(contract: contract) }
}

extension Lithic.Path.V1.ThreeDsDecisioning.Simulate.EnterOtp {
    public func create(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, otp: String) async throws(Lithic.Failure) {
        try await self.contract.v1.threeDsDecisioning.simulate.enterOtp.create(LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Request.Create(token: token, otp: otp))
    }
}
