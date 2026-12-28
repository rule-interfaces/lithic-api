public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts.API.V2.AuthRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func get(authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Versions.Reply.Get
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Versions: HTTP.Interface {}

extension LithicContracts.API.V2.AuthRules.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "versions"
    }
}

extension LithicContracts.API.V2.AuthRules.Versions {
    public enum Reply {}
}

extension LithicContracts.API.V2.AuthRules.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.AuthRuleVersion]

        public init(data: [Lithic.AuthRuleVersion]) {
            self.data = data
        }
    }
}
