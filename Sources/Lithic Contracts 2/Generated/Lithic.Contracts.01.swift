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

extension LithicContracts2.V1.FinancialAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balances: Balances.Interface, Sendable {
        public protocol Interface {
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.FinancialAccounts.Balances.Request.ListQuery
            ) async throws(Lithic.Failure) -> LithicContracts2.V1.FinancialAccounts.Balances.Reply.List
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Balances: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.Balances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "balances"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.Balances.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Balances {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.Balances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(balanceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, lastTransactionEventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.balanceDate = balanceDate
            self.lastTransactionEventToken = lastTransactionEventToken
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Balances {
    public enum Reply {}
}

extension LithicContracts2.V1.FinancialAccounts.Balances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.FinancialAccountBalance]
        public var hasMore: Bool

        public init(data: [Lithic.FinancialAccountBalance], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
