public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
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
public import Lithic_Types_2

extension LithicContracts.API.V2.AuthRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func get(
                authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts.API.V2.AuthRules.Features.Request.GetQuery
            ) async throws(Lithic.Failure) -> Lithic.AuthRuleFeatureState
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Features: HTTP.Interface {}

extension LithicContracts.API.V2.AuthRules.Features.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "features"
        HTTP.Query.form(LithicContracts.API.V2.AuthRules.Features.Request.GetQuery.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Features {
    public enum Request {}
}

extension LithicContracts.API.V2.AuthRules.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.accountToken = accountToken
            self.cardToken = cardToken
        }
    }
}
