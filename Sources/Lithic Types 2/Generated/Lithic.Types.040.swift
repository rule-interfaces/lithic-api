public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialAccountResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: Lithic.FinancialAccountResponse.TypeValue
        public var status: Lithic.FinancialAccountResponse.Status
        public var isForBenefitOf: Bool
        public var routingNumber: String?
        public var accountNumber: String?
        public var blockchainAddresses: [String: String]?
        public var nickname: String?
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var substatus: Lithic.FinancialAccountResponse.Substatus?
        public var userDefinedStatus: String?
        public var creditConfiguration: Lithic.FinancialAccountCreditConfig?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Lithic.FinancialAccountResponse.TypeValue,
            status: Lithic.FinancialAccountResponse.Status,
            isForBenefitOf: Bool,
            routingNumber: String? = nil,
            accountNumber: String? = nil,
            blockchainAddresses: [String: String]? = nil,
            nickname: String? = nil,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            substatus: Lithic.FinancialAccountResponse.Substatus? = nil,
            userDefinedStatus: String? = nil,
            creditConfiguration: Lithic.FinancialAccountCreditConfig? = nil
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.type = type
            self.status = status
            self.isForBenefitOf = isForBenefitOf
            self.routingNumber = routingNumber
            self.accountNumber = accountNumber
            self.blockchainAddresses = blockchainAddresses
            self.nickname = nickname
            self.accountToken = accountToken
            self.substatus = substatus
            self.userDefinedStatus = userDefinedStatus
            self.creditConfiguration = creditConfiguration
        }
    }
}

extension Lithic.FinancialAccountResponse.TypeValue.InstanceFinancialAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISSUING": .issuing
            case "RESERVE": .reserve
            case "OPERATING": .operating
            case "CHARGED_OFF_FEES": .chargedOffFees
            case "CHARGED_OFF_INTEREST": .chargedOffInterest
            case "CHARGED_OFF_PRINCIPAL": .chargedOffPrincipal
            case "SECURITY": .security
            case "PROGRAM_RECEIVABLES": .programReceivables
            case "COLLECTION": .collection
            case "PROGRAM_BANK_ACCOUNTS_PAYABLE": .programBankAccountsPayable
            case "EARLY_DIRECT_DEPOSIT_FLOAT": .earlyDirectDepositFloat
            case "PROVISIONAL_CREDIT_ACCOUNT": .provisionalCreditAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issuing: "ISSUING"
        case .reserve: "RESERVE"
        case .operating: "OPERATING"
        case .chargedOffFees: "CHARGED_OFF_FEES"
        case .chargedOffInterest: "CHARGED_OFF_INTEREST"
        case .chargedOffPrincipal: "CHARGED_OFF_PRINCIPAL"
        case .security: "SECURITY"
        case .programReceivables: "PROGRAM_RECEIVABLES"
        case .collection: "COLLECTION"
        case .programBankAccountsPayable: "PROGRAM_BANK_ACCOUNTS_PAYABLE"
        case .earlyDirectDepositFloat: "EARLY_DIRECT_DEPOSIT_FLOAT"
        case .provisionalCreditAccount: "PROVISIONAL_CREDIT_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialAccountResponse.TypeValue.AccountFinancialAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISSUING": .issuing
            case "OPERATING": .operating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issuing: "ISSUING"
        case .operating: "OPERATING"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialAccountResponse.TypeValue {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("ISSUING"),
                        .string("RESERVE"),
                        .string("OPERATING"),
                        .string("CHARGED_OFF_FEES"),
                        .string("CHARGED_OFF_INTEREST"),
                        .string("CHARGED_OFF_PRINCIPAL"),
                        .string("SECURITY"),
                        .string("PROGRAM_RECEIVABLES"),
                        .string("COLLECTION"),
                        .string("PROGRAM_BANK_ACCOUNTS_PAYABLE"),
                        .string("EARLY_DIRECT_DEPOSIT_FLOAT"),
                        .string("PROVISIONAL_CREDIT_ACCOUNT"),
                    ].contains(json)
                {
                    return .instanceFinancialAccountType(try Lithic.FinancialAccountResponse.TypeValue.InstanceFinancialAccountType.coder.parse(json: json))
                }
                if json.isString && [.string("ISSUING"), .string("OPERATING")].contains(json) {
                    return .accountFinancialAccountType(try Lithic.FinancialAccountResponse.TypeValue.AccountFinancialAccountType.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .instanceFinancialAccountType(let value): try Lithic.FinancialAccountResponse.TypeValue.InstanceFinancialAccountType.coder.json(value)
                case .accountFinancialAccountType(let value): try Lithic.FinancialAccountResponse.TypeValue.AccountFinancialAccountType.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.FinancialAccountResponse.TypeValue {
    public enum InstanceFinancialAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issuing
        case reserve
        case operating
        case chargedOffFees
        case chargedOffInterest
        case chargedOffPrincipal
        case security
        case programReceivables
        case collection
        case programBankAccountsPayable
        case earlyDirectDepositFloat
        case provisionalCreditAccount
        case other(String)
    }
}

extension Lithic.FinancialAccountResponse.TypeValue {
    public enum AccountFinancialAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issuing
        case operating
        case other(String)
    }
}

extension Lithic.FinancialAccountResponse.Status {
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

extension Lithic.FinancialAccountResponse.Substatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHARGED_OFF_DELINQUENT": .chargedOffDelinquent
            case "CHARGED_OFF_FRAUD": .chargedOffFraud
            case "END_USER_REQUEST": .endUserRequest
            case "BANK_REQUEST": .bankRequest
            case "DELINQUENT": .delinquent
            case "INTEREST_AND_FEES_PAUSED": .interestAndFeesPaused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargedOffDelinquent: "CHARGED_OFF_DELINQUENT"
        case .chargedOffFraud: "CHARGED_OFF_FRAUD"
        case .endUserRequest: "END_USER_REQUEST"
        case .bankRequest: "BANK_REQUEST"
        case .delinquent: "DELINQUENT"
        case .interestAndFeesPaused: "INTEREST_AND_FEES_PAUSED"
        case .other(let value): value
        }
    }
}

extension Lithic.FinancialAccountResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case instanceFinancialAccountType(Lithic.FinancialAccountResponse.TypeValue.InstanceFinancialAccountType)
        indirect case accountFinancialAccountType(Lithic.FinancialAccountResponse.TypeValue.AccountFinancialAccountType)
        case other(JSON)
    }
}

extension Lithic.FinancialAccountResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case suspended
        case pending
        case other(String)
    }
}

extension Lithic.FinancialAccountResponse {
    public enum Substatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargedOffDelinquent
        case chargedOffFraud
        case endUserRequest
        case bankRequest
        case delinquent
        case interestAndFeesPaused
        case other(String)
    }
}

extension Lithic.FinancialAccountResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": token as Any,
                "created": created as Any,
                "updated": updated as Any,
                "type": type as Any,
                "status": status as Any,
                "isForBenefitOf": isForBenefitOf as Any,
                "routingNumber": routingNumber as Any,
                "accountNumber": accountNumber.map { _ in "hidden" } as Any,
                "blockchainAddresses": blockchainAddresses as Any,
                "nickname": nickname as Any,
                "accountToken": accountToken as Any,
                "substatus": substatus as Any,
                "userDefinedStatus": userDefinedStatus as Any,
                "creditConfiguration": creditConfiguration as Any,
            ],
            displayStyle: .struct
        )
    }
}
