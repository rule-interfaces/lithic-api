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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts2.V1.TransactionMonitoring.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(
                caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request.ListQuery
            ) async throws(Lithic.Failure) -> LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Reply.List
            func create(
                caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request.Create
            ) async throws(Lithic.Failure) -> Lithic.File
            func get(caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, fileToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.File
            func delete(caseToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, fileToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files: HTTP.Interface {}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "files"
        HTTP.Query.form(LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "files"
        HTTP.Body.json(LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request.Create.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/transaction_monitoring/cases"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files {
    public enum Request {}
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?

        public init(startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, pageSize: Int64? = nil) {
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
            self.pageSize = pageSize
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files {
    public enum Reply {}
}

extension LithicContracts2.V1.TransactionMonitoring.CasesValue.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.File]
        public var hasMore: Bool

        public init(data: [Lithic.File], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
