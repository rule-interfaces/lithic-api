public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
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

extension LithicContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinancialAccounts: FinancialAccounts.Interface, Sendable {
        public protocol Interface {
            var balances: LithicContracts2.V1.FinancialAccounts.Balances { get }
            var openToBuy: LithicContracts2.V1.FinancialAccounts.OpenToBuy { get }
            var creditConfiguration: LithicContracts2.V1.FinancialAccounts.CreditConfiguration { get }
            var financialTransactions: LithicContracts2.V1.FinancialAccounts.FinancialTransactions { get }
            var holds: LithicContracts2.V1.FinancialAccounts.Holds { get }
            var statements: LithicContracts2.V1.FinancialAccounts.Statements { get }
            var loanTapes: LithicContracts2.V1.FinancialAccounts.LoanTapes { get }
            var loanTapeConfiguration: LithicContracts2.V1.FinancialAccounts.LoanTapeConfiguration { get }
            var installmentPlans: LithicContracts2.V1.FinancialAccounts.InstallmentPlans { get }
            var interestTierSchedule: LithicContracts2.V1.FinancialAccounts.InterestTierSchedule { get }
            func list(_ query: LithicContracts2.V1.FinancialAccounts.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.FinancialAccountsResponse
            func create(
                _ headers: LithicContracts2.V1.FinancialAccounts.Request.CreateHeaders,
                _ request: LithicContracts2.V1.FinancialAccounts.Request.Create
            ) async throws(Lithic.Failure) -> Lithic.FinancialAccountResponse
            func get(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.FinancialAccountResponse
            func update(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.FinancialAccounts.Request.Update
            ) async throws(Lithic.Failure) -> Lithic.FinancialAccountResponse
            func registerAccountNumber(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.FinancialAccounts.Request.RegisterAccountNumber
            ) async throws(Lithic.Failure)
            func updateStatus(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus
            ) async throws(Lithic.Failure) -> Lithic.FinancialAccountResponse
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_accounts"
        HTTP.Header.record(LithicContracts2.V1.FinancialAccounts.Request.CreateHeaders.self)
        HTTP.Body.json(LithicContracts2.V1.FinancialAccounts.Request.Create.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts2.V1.FinancialAccounts.Request.Update.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.RegisterAccountNumber: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "register_account_number"
        HTTP.Body.json(LithicContracts2.V1.FinancialAccounts.Request.RegisterAccountNumber.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.UpdateStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "update_status"
        HTTP.Body.json(LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: LithicContracts2.V1.FinancialAccounts.Request.ListQuery.TypeValue?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: LithicContracts2.V1.FinancialAccounts.Request.ListQuery.TypeValue? = nil
        ) {
            self.accountToken = accountToken
            self.businessAccountToken = businessAccountToken
            self.type = type
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nickname: String
        public let type: LithicContracts2.V1.FinancialAccounts.Request.Create.TypeValue
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isForBenefitOf: Bool?

        public init(nickname: String, accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, isForBenefitOf: Bool? = nil) {
            self.nickname = nickname
            self.accountToken = accountToken
            self.isForBenefitOf = isForBenefitOf
            self.type = .operating
        }

        private init(nickname: String, type: LithicContracts2.V1.FinancialAccounts.Request.Create.TypeValue, accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?, isForBenefitOf: Bool?) {
            self.nickname = nickname
            self.type = type
            self.accountToken = accountToken
            self.isForBenefitOf = isForBenefitOf
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var nickname: String?

        public init(nickname: String? = nil) {
            self.nickname = nickname
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterAccountNumber: Hashable, Sendable, JSON.Coded {
        public var accountNumber: String

        public init(accountNumber: String) {
            self.accountNumber = accountNumber
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStatus: Hashable, Sendable, JSON.Coded {
        public var status: LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Status
        public var substatus: LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Substatus?
        public var userDefinedStatus: String?

        public init(
            status: LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Status,
            substatus: LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Substatus? = nil,
            userDefinedStatus: String? = nil
        ) {
            self.status = status
            self.substatus = substatus
            self.userDefinedStatus = userDefinedStatus
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.FinancialAccounts.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case issuing = "ISSUING"
        case operating = "OPERATING"
        case reserve = "RESERVE"
        case security = "SECURITY"
        case earlyDirectDepositFloat = "EARLY_DIRECT_DEPOSIT_FLOAT"
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LithicContracts2.V1.FinancialAccounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension LithicContracts2.V1.FinancialAccounts.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case operating = "OPERATING"
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request.RegisterAccountNumber: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accountNumber": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "CLOSED": .closed
            case "SUSPENDED": .suspended
            case "PENDING": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .closed: "CLOSED"
        case .suspended: "SUSPENDED"
        case .pending: "PENDING"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus.Substatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHARGED_OFF_FRAUD": .chargedOffFraud
            case "END_USER_REQUEST": .endUserRequest
            case "BANK_REQUEST": .bankRequest
            case "CHARGED_OFF_DELINQUENT": .chargedOffDelinquent
            case "INTEREST_AND_FEES_PAUSED": .interestAndFeesPaused
            case "DELINQUENT": .delinquent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargedOffFraud: "CHARGED_OFF_FRAUD"
        case .endUserRequest: "END_USER_REQUEST"
        case .bankRequest: "BANK_REQUEST"
        case .chargedOffDelinquent: "CHARGED_OFF_DELINQUENT"
        case .interestAndFeesPaused: "INTEREST_AND_FEES_PAUSED"
        case .delinquent: "DELINQUENT"
        case .other(let value): value
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case suspended
        case pending
        case other(String)
    }
}

extension LithicContracts2.V1.FinancialAccounts.Request.UpdateStatus {
    public enum Substatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargedOffFraud
        case endUserRequest
        case bankRequest
        case chargedOffDelinquent
        case interestAndFeesPaused
        case delinquent
        case other(String)
    }
}
