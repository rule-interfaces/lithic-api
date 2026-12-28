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
public import Lithic_Types_1
public import Lithic_Types_2

extension LithicContracts2.V1.Reports.Settlement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkTotals: NetworkTotals.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.NetworkTotalsList
            func get(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.NetworkTotal
        }
    }
}

extension LithicContracts2.V1.Reports.Settlement.NetworkTotals: HTTP.Interface {}

extension LithicContracts2.V1.Reports.Settlement.NetworkTotals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reports/settlement/network_totals"
        HTTP.Query.form(LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.Reports.Settlement.NetworkTotals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reports/settlement/network_totals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.Reports.Settlement.NetworkTotals {
    public enum Request {}
}

extension LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var reportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var reportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var networkReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var networkReportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var networkReportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var lithicReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var lithicReportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var lithicReportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var network: LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery.Network?
        public var institutionId: String?
        public var settlementInstitutionId: String?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            reportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            reportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            networkReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            networkReportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            networkReportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            lithicReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            lithicReportDateBegin: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            lithicReportDateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            network: LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery.Network? = nil,
            institutionId: String? = nil,
            settlementInstitutionId: String? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            startingAfter: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.reportDate = reportDate
            self.reportDateBegin = reportDateBegin
            self.reportDateEnd = reportDateEnd
            self.networkReportDate = networkReportDate
            self.networkReportDateBegin = networkReportDateBegin
            self.networkReportDateEnd = networkReportDateEnd
            self.lithicReportDate = lithicReportDate
            self.lithicReportDateBegin = lithicReportDateBegin
            self.lithicReportDateEnd = lithicReportDateEnd
            self.network = network
            self.institutionId = institutionId
            self.settlementInstitutionId = settlementInstitutionId
            self.begin = begin
            self.end = end
            self.pageSize = pageSize
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
        }
    }
}

extension LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery.Network {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.Reports.Settlement.NetworkTotals.Request.ListQuery {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allpoint = "ALLPOINT"
        case amex = "AMEX"
        case visa = "VISA"
        case mastercard = "MASTERCARD"
        case maestro = "MAESTRO"
        case interlink = "INTERLINK"
        case moneypass = "MONEYPASS"
        case nyce = "NYCE"
    }
}
