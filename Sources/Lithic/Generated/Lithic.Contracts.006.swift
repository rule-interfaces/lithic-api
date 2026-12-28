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
public import Lithic_Types_2

extension LithicContracts.API.V2.AuthRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backtests: Backtests.Interface, Sendable {
        public protocol Interface {
            func list(
                authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts.API.V2.AuthRules.Backtests.Request.ListQuery
            ) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Backtests.Reply.List
            func create(
                authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts.API.V2.AuthRules.Backtests.Request.Create
            ) async throws(Lithic.Failure) -> LithicContracts.API.V2.AuthRules.Backtests.Reply.Create
            func get(authRuleToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, authRuleBacktestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BacktestResults
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Backtests: HTTP.Interface {}

extension LithicContracts.API.V2.AuthRules.Backtests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "backtests"
        HTTP.Query.form(LithicContracts.API.V2.AuthRules.Backtests.Request.ListQuery.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Backtests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "backtests"
        HTTP.Body.json(LithicContracts.API.V2.AuthRules.Backtests.Request.Create.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Backtests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/auth_rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "backtests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts.API.V2.AuthRules.Backtests {
    public enum Request {}
}

extension LithicContracts.API.V2.AuthRules.Backtests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, pageSize: Int64? = nil, startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Backtests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Backtests {
    public enum Reply {}
}

extension LithicContracts.API.V2.AuthRules.Backtests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.BacktestListItem]
        public var hasMore: Bool

        public init(data: [Lithic.BacktestListItem], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts.API.V2.AuthRules.Backtests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var backtestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(backtestToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.backtestToken = backtestToken
        }
    }
}
