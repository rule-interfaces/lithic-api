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
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            func update(authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts.API.V2.AuthRules.Entities.Request.Update) async throws(Lithic.Failure) -> Lithic.AuthRule
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Entities: HTTP.Interface {}

extension LithicContracts.API.V2.AuthRules.Entities.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "entities"
        HTTP.Body.json(LithicContracts.API.V2.AuthRules.Entities.Request.Update.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Entities {
    public enum Request {}
}

extension LithicContracts.API.V2.AuthRules.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var add: Lithic.AuthRuleEntities?
        public var remove: Lithic.AuthRuleEntities?

        public init(add: Lithic.AuthRuleEntities? = nil, remove: Lithic.AuthRuleEntities? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}
