public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThreeDsAuthentication: ThreeDsAuthentication.Interface, Sendable {
        public protocol Interface {
            var simulate: LithicContracts2.V1.ThreeDsAuthentication.Simulate { get }
            func get(threeDsAuthenticationToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.Authentication
        }
    }
}

extension LithicContracts2.V1.ThreeDsAuthentication: HTTP.Interface {}

extension LithicContracts2.V1.ThreeDsAuthentication.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/three_ds_authentication"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
