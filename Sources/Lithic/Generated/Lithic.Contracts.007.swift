public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts.API.V2.AuthRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts.API.V2.AuthRules.Results.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Results.Reply.List
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Results: HTTP.Interface {}

extension LithicContracts.API.V2.AuthRules.Results.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/auth_rules/results"
        HTTP.Query.form(LithicContracts.API.V2.AuthRules.Results.Request.ListQuery.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Results {
    public enum Request {}
}

extension LithicContracts.API.V2.AuthRules.Results.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hasActions: Bool?

        public init(
            endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageSize: Int64? = nil,
            startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hasActions: Bool? = nil
        ) {
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
            self.eventToken = eventToken
            self.authRuleToken = authRuleToken
            self.begin = begin
            self.end = end
            self.hasActions = hasActions
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Results {
    public enum Reply {}
}

extension LithicContracts.API.V2.AuthRules.Results.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.AuthRuleResult]
        public var hasMore: Bool

        public init(data: [Lithic.AuthRuleResult], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
