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

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balances: Balances.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts1.V1.Balances.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.Balances.Reply.List
        }
    }
}

extension LithicContracts1.V1.Balances: HTTP.Interface {}

extension LithicContracts1.V1.Balances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/balances"
        HTTP.Query.form(LithicContracts1.V1.Balances.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.Balances {
    public enum Request {}
}

extension LithicContracts1.V1.Balances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var financialAccountType: LithicContracts1.V1.Balances.Request.ListQuery.FinancialAccountType?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            financialAccountType: LithicContracts1.V1.Balances.Request.ListQuery.FinancialAccountType? = nil
        ) {
            self.accountToken = accountToken
            self.businessAccountToken = businessAccountToken
            self.balanceDate = balanceDate
            self.financialAccountType = financialAccountType
        }
    }
}

extension LithicContracts1.V1.Balances {
    public enum Reply {}
}

extension LithicContracts1.V1.Balances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.Balance]
        public var hasMore: Bool

        public init(data: [Lithic.Balance], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.Balances.Request.ListQuery.FinancialAccountType {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.Balances.Request.ListQuery {
    public enum FinancialAccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case issuing = "ISSUING"
        case operating = "OPERATING"
        case reserve = "RESERVE"
        case security = "SECURITY"
    }
}
