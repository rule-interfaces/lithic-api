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
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lithic_Types
public import Lithic_Types_2

extension LithicContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts.API.V2.Disputes.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.DisputesResponse
            func get(disputeToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.Dispute
        }
    }
}

extension LithicContracts.API.V2.Disputes: HTTP.Interface {}

extension LithicContracts.API.V2.Disputes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/disputes"
        HTTP.Query.form(LithicContracts.API.V2.Disputes.Request.ListQuery.self)
    }
}

extension LithicContracts.API.V2.Disputes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/disputes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts.API.V2.Disputes {
    public enum Request {}
}

extension LithicContracts.API.V2.Disputes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var startingAfter: String?
        public var endingBefore: String?
        public var disputedTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var claimToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil,
            endingBefore: String? = nil,
            disputedTransactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            claimToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            cardToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.begin = begin
            self.end = end
            self.pageSize = pageSize
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
            self.disputedTransactionToken = disputedTransactionToken
            self.claimToken = claimToken
            self.cardToken = cardToken
            self.accountToken = accountToken
        }
    }
}
