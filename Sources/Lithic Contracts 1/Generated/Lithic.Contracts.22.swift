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

extension LithicContracts1.V1.Disputes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evidences: Evidences.Interface, Sendable {
        public protocol Interface {
            func list(
                disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts1.V1.Disputes.Evidences.Request.ListQuery
            ) async throws(Lithic.Failure) -> LithicContracts1.V1.Disputes.Evidences.Reply.List
            func create(disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.Disputes.Evidences.Request.Create) async throws(Lithic.Failure) -> Lithic.DisputeEvidence
            func get(disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, evidenceToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.DisputeEvidence
            func delete(disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, evidenceToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.DisputeEvidence
        }
    }
}

extension LithicContracts1.V1.Disputes.Evidences: HTTP.Interface {}

extension LithicContracts1.V1.Disputes.Evidences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/disputes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "evidences"
        HTTP.Query.form(LithicContracts1.V1.Disputes.Evidences.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.Disputes.Evidences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/disputes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "evidences"
        HTTP.Body.json(LithicContracts1.V1.Disputes.Evidences.Request.Create.self)
    }
}

extension LithicContracts1.V1.Disputes.Evidences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/disputes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "evidences"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.Disputes.Evidences.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/disputes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "evidences"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.Disputes.Evidences {
    public enum Request {}
}

extension LithicContracts1.V1.Disputes.Evidences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.Disputes.Evidences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filename: String?

        public init(filename: String? = nil) {
            self.filename = filename
        }
    }
}

extension LithicContracts1.V1.Disputes.Evidences {
    public enum Reply {}
}

extension LithicContracts1.V1.Disputes.Evidences.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.DisputeEvidence]
        public var hasMore: Bool

        public init(data: [Lithic.DisputeEvidence], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
