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
public import Lithic_Types_1

extension LithicContracts2.V1.TransactionMonitoring.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func create(
                caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request.Create
            ) async throws(Lithic.Failure) -> Lithic.CaseActivity
            func update(
                caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                commentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request.Update
            ) async throws(Lithic.Failure) -> Lithic.CaseActivity
            func delete(caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, commentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments: HTTP.Interface {}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "comments"
        HTTP.Body.json(LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request.Create.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "comments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request.Update.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "comments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments {
    public enum Request {}
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var actorToken: String?

        public init(comment: String, actorToken: String? = nil) {
            self.comment = comment
            self.actorToken = actorToken
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var actorToken: String?

        public init(comment: String, actorToken: String? = nil) {
            self.comment = comment
            self.actorToken = actorToken
        }
    }
}
