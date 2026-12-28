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

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountActivity: AccountActivity.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts2.V1.AccountActivity.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.BaseTransactionsResponse
            func get(transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BaseTransactionResponse
        }
    }
}

extension LithicContracts2.V1.AccountActivity: HTTP.Interface {}

extension LithicContracts2.V1.AccountActivity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account_activity"
        HTTP.Query.form(LithicContracts2.V1.AccountActivity.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.AccountActivity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account_activity"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.AccountActivity {
    public enum Request {}
}

extension LithicContracts2.V1.AccountActivity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: LithicContracts2.V1.AccountActivity.Request.ListQuery.Status?
        public var result: LithicContracts2.V1.AccountActivity.Request.ListQuery.Result?
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var category: LithicContracts2.V1.AccountActivity.Request.ListQuery.Category?
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            status: LithicContracts2.V1.AccountActivity.Request.ListQuery.Status? = nil,
            result: LithicContracts2.V1.AccountActivity.Request.ListQuery.Result? = nil,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            category: LithicContracts2.V1.AccountActivity.Request.ListQuery.Category? = nil,
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.status = status
            self.result = result
            self.financialAccountToken = financialAccountToken
            self.businessAccountToken = businessAccountToken
            self.accountToken = accountToken
            self.category = category
            self.begin = begin
            self.endingBefore = endingBefore
            self.end = end
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts2.V1.AccountActivity.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.AccountActivity.Request.ListQuery.Result {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.AccountActivity.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.AccountActivity.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case declined = "DECLINED"
        case expired = "EXPIRED"
        case pending = "PENDING"
        case returned = "RETURNED"
        case reversed = "REVERSED"
        case settled = "SETTLED"
        case voided = "VOIDED"
    }
}

extension LithicContracts2.V1.AccountActivity.Request.ListQuery {
    public enum Result: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case approved = "APPROVED"
        case declined = "DECLINED"
    }
}

extension LithicContracts2.V1.AccountActivity.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach = "ACH"
        case wire = "WIRE"
        case stablecoin = "STABLECOIN"
        case intraBank = "INTRA_BANK"
        case balanceOrFunding = "BALANCE_OR_FUNDING"
        case fee = "FEE"
        case reward = "REWARD"
        case adjustment = "ADJUSTMENT"
        case derecognition = "DERECOGNITION"
        case dispute = "DISPUTE"
        case card = "CARD"
        case externalAch = "EXTERNAL_ACH"
        case externalCheck = "EXTERNAL_CHECK"
        case externalFednow = "EXTERNAL_FEDNOW"
        case externalRtp = "EXTERNAL_RTP"
        case externalStablecoin = "EXTERNAL_STABLECOIN"
        case externalTransfer = "EXTERNAL_TRANSFER"
        case externalWire = "EXTERNAL_WIRE"
        case managementAdjustment = "MANAGEMENT_ADJUSTMENT"
        case managementDispute = "MANAGEMENT_DISPUTE"
        case managementFee = "MANAGEMENT_FEE"
        case managementReward = "MANAGEMENT_REWARD"
        case managementDisbursement = "MANAGEMENT_DISBURSEMENT"
        case hold = "HOLD"
        case programFunding = "PROGRAM_FUNDING"
        case programTransfer = "PROGRAM_TRANSFER"
    }
}
