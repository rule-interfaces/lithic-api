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
public import Lithic_Types_2

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalBankAccounts: ExternalBankAccounts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery) async throws(Lithic.Failure) -> Lithic.BankAccountsApiResponse
            func create(_ request: LithicContracts1.V1.ExternalBankAccounts.Request.CreateBody) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
            func get(externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
            func update(
                externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.ExternalBankAccounts.Request.Update
            ) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
            func microDeposits(
                externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.ExternalBankAccounts.Request.MicroDeposits
            ) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
            func pause(externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
            func retryMicroDeposits(
                externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.ExternalBankAccounts.Request.RetryMicroDeposits
            ) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
            func retryPrenote(
                externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.ExternalBankAccounts.Request.RetryPrenote
            ) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
            func setVerificationMethod(
                externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod
            ) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
            func unpause(externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BankAccountApiResponse
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts: HTTP.Interface {}

extension LithicContracts1.V1.ExternalBankAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/external_bank_accounts"
        HTTP.Query.form(LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_bank_accounts"
        HTTP.Body.json(LithicContracts1.V1.ExternalBankAccounts.Request.CreateBody.self)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/external_bank_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/external_bank_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts1.V1.ExternalBankAccounts.Request.Update.self)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.MicroDeposits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_bank_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "micro_deposits"
        HTTP.Body.json(LithicContracts1.V1.ExternalBankAccounts.Request.MicroDeposits.self)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_bank_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "pause"
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.RetryMicroDeposits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_bank_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "retry_micro_deposits"
        HTTP.Body.json(LithicContracts1.V1.ExternalBankAccounts.Request.RetryMicroDeposits.self)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.RetryPrenote: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_bank_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "retry_prenote"
        HTTP.Body.json(LithicContracts1.V1.ExternalBankAccounts.Request.RetryPrenote.self)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.SetVerificationMethod: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_bank_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "set_verification_method"
        HTTP.Body.json(LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod.self)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Unpause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_bank_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "unpause"
    }
}

extension LithicContracts1.V1.ExternalBankAccounts {
    public enum Request {}
}

extension LithicContracts1.V1.ExternalBankAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accountTypes: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.AccountTypes]?
        public var countries: [String]?
        public var ownerTypes: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.OwnerTypes]?
        public var states: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.States]?
        public var verificationStates: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.VerificationStates]?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountTypes: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.AccountTypes]? = nil,
            countries: [String]? = nil,
            ownerTypes: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.OwnerTypes]? = nil,
            states: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.States]? = nil,
            verificationStates: [LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.VerificationStates]? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.accountToken = accountToken
            self.accountTypes = accountTypes
            self.countries = countries
            self.ownerTypes = ownerTypes
            self.states = states
            self.verificationStates = verificationStates
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case bankVerifiedCreateBankAccountApiRequest(Lithic.BankVerifiedCreateBankAccountApiRequest)
        indirect case externallyVerifiedCreateBankAccountApiRequest(Lithic.ExternallyVerifiedCreateBankAccountApiRequest)
        indirect case unverifiedCreateBankAccountApiRequest(Lithic.UnverifiedCreateBankAccountApiRequest)
        case other(JSON)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var owner: String?
        public var ownerType: LithicContracts1.V1.ExternalBankAccounts.Request.Update.OwnerType?
        public var name: String?
        public var companyId: String?
        public var address: Lithic.ExternalBankAccountAddress?
        public var dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var doingBusinessAs: String?
        public var userDefinedId: String?
        public var type: LithicContracts1.V1.ExternalBankAccounts.Request.Update.TypeValue?

        public init(
            owner: String? = nil,
            ownerType: LithicContracts1.V1.ExternalBankAccounts.Request.Update.OwnerType? = nil,
            name: String? = nil,
            companyId: String? = nil,
            address: Lithic.ExternalBankAccountAddress? = nil,
            dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            doingBusinessAs: String? = nil,
            userDefinedId: String? = nil,
            type: LithicContracts1.V1.ExternalBankAccounts.Request.Update.TypeValue? = nil
        ) {
            self.owner = owner
            self.ownerType = ownerType
            self.name = name
            self.companyId = companyId
            self.address = address
            self.dob = dob
            self.doingBusinessAs = doingBusinessAs
            self.userDefinedId = userDefinedId
            self.type = type
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicroDeposits: Hashable, Sendable, JSON.Coded {
        public var microDeposits: [Int64]

        public init(microDeposits: [Int64]) {
            self.microDeposits = microDeposits
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryMicroDeposits: Hashable, Sendable, JSON.Coded {
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.financialAccountToken = financialAccountToken
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryPrenote: Hashable, Sendable, JSON.Coded {
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.financialAccountToken = financialAccountToken
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetVerificationMethod: Hashable, Sendable, JSON.Coded {
        public var verificationMethod: LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod.VerificationMethod
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            verificationMethod: LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod.VerificationMethod,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.verificationMethod = verificationMethod
            self.financialAccountToken = financialAccountToken
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.AccountTypes {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.OwnerTypes {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.States {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery.VerificationStates {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery {
    public enum AccountTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking = "CHECKING"
        case savings = "SAVINGS"
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery {
    public enum OwnerTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case individual = "INDIVIDUAL"
        case business = "BUSINESS"
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery {
    public enum States: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled = "ENABLED"
        case closed = "CLOSED"
        case paused = "PAUSED"
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.ListQuery {
    public enum VerificationStates: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case enabled = "ENABLED"
        case failedVerification = "FAILED_VERIFICATION"
        case insufficientFunds = "INSUFFICIENT_FUNDS"
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.CreateBody {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["verification_method"] == .string("EXTERNALLY_VERIFIED") {
                    return .externallyVerifiedCreateBankAccountApiRequest(try Lithic.ExternallyVerifiedCreateBankAccountApiRequest.coder.parse(json: json))
                }
                if json.isObject && json["verification_method"] == .string("UNVERIFIED") {
                    return .unverifiedCreateBankAccountApiRequest(try Lithic.UnverifiedCreateBankAccountApiRequest.coder.parse(json: json))
                }
                if json.isObject && (json["verification_method"] == .string("MICRO_DEPOSIT") || json["verification_method"] == .string("PRENOTE")) {
                    return .bankVerifiedCreateBankAccountApiRequest(try Lithic.BankVerifiedCreateBankAccountApiRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bankVerifiedCreateBankAccountApiRequest(let value): try Lithic.BankVerifiedCreateBankAccountApiRequest.coder.json(value)
                case .externallyVerifiedCreateBankAccountApiRequest(let value): try Lithic.ExternallyVerifiedCreateBankAccountApiRequest.coder.json(value)
                case .unverifiedCreateBankAccountApiRequest(let value): try Lithic.UnverifiedCreateBankAccountApiRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.Update.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDIVIDUAL": .individual
            case "BUSINESS": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "INDIVIDUAL"
        case .business: "BUSINESS"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECKING": .checking
            case "SAVINGS": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "CHECKING"
        case .savings: "SAVINGS"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.Update {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MICRO_DEPOSIT": .microDeposit
            case "PRENOTE": .prenote
            case "EXTERNALLY_VERIFIED": .externallyVerified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .microDeposit: "MICRO_DEPOSIT"
        case .prenote: "PRENOTE"
        case .externallyVerified: "EXTERNALLY_VERIFIED"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.ExternalBankAccounts.Request.SetVerificationMethod {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case microDeposit
        case prenote
        case externallyVerified
        case other(String)
    }
}
