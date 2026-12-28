public import Coder
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types

extension LithicContracts2.V1.ThreeDsDecisioning.Simulate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnterOtp: EnterOtp.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Request.Create) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp: HTTP.Interface {}

extension LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/three_ds_decisioning/simulate/enter_otp"
        HTTP.Body.json(LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Request.Create.self)
    }
}

extension LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp {
    public enum Request {}
}

extension LithicContracts2.V1.ThreeDsDecisioning.Simulate.EnterOtp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var otp: String

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, otp: String) {
            self.token = token
            self.otp = otp
        }
    }
}
