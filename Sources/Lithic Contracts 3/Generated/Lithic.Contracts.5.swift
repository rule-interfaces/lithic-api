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

extension LithicContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FundingEvents: FundingEvents.Interface, Sendable {
        public protocol Interface {
            var details: LithicContracts3.V1.FundingEvents.Details { get }
            func list(_ query: LithicContracts3.V1.FundingEvents.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.FundingEventResponses
            func get(fundingEventToken: String) async throws(Lithic.Failure) -> Lithic.FundingEventResponse
        }
    }
}

extension LithicContracts3.V1.FundingEvents: HTTP.Interface {}

extension LithicContracts3.V1.FundingEvents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/funding_events"
        HTTP.Query.form(LithicContracts3.V1.FundingEvents.Request.ListQuery.self)
    }
}

extension LithicContracts3.V1.FundingEvents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/funding_events"
        \.fundingEventToken
    }
}

extension LithicContracts3.V1.FundingEvents {
    public enum Request {}
}

extension LithicContracts3.V1.FundingEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var networkSettlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            networkSettlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.networkSettlementDate = networkSettlementDate
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}
