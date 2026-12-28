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
    public struct BankVerifiedCreateBankAccountApiRequest: Hashable, Sendable, JSON.Coded {
        public var verificationMethod: Lithic.BankVerifiedCreateBankAccountApiRequest.VerificationMethod
        public var ownerType: Lithic.BankVerifiedCreateBankAccountApiRequest.OwnerType
        public var owner: String
        public var type: Lithic.BankVerifiedCreateBankAccountApiRequest.TypeValue
        public var routingNumber: String
        public var accountNumber: String
        public var country: String
        public var currency: String
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var companyId: String?
        public var doingBusinessAs: String?
        public var dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var userDefinedId: String?
        public var name: String?
        public var verificationEnforcement: Bool?
        public var address: Lithic.ExternalBankAccountAddress?

        public init(
            verificationMethod: Lithic.BankVerifiedCreateBankAccountApiRequest.VerificationMethod,
            ownerType: Lithic.BankVerifiedCreateBankAccountApiRequest.OwnerType,
            owner: String,
            type: Lithic.BankVerifiedCreateBankAccountApiRequest.TypeValue,
            routingNumber: String,
            accountNumber: String,
            country: String,
            currency: String,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            companyId: String? = nil,
            doingBusinessAs: String? = nil,
            dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            userDefinedId: String? = nil,
            name: String? = nil,
            verificationEnforcement: Bool? = nil,
            address: Lithic.ExternalBankAccountAddress? = nil
        ) {
            self.verificationMethod = verificationMethod
            self.ownerType = ownerType
            self.owner = owner
            self.type = type
            self.routingNumber = routingNumber
            self.accountNumber = accountNumber
            self.country = country
            self.currency = currency
            self.financialAccountToken = financialAccountToken
            self.accountToken = accountToken
            self.companyId = companyId
            self.doingBusinessAs = doingBusinessAs
            self.dob = dob
            self.userDefinedId = userDefinedId
            self.name = name
            self.verificationEnforcement = verificationEnforcement
            self.address = address
        }
    }
}

extension Lithic.BankVerifiedCreateBankAccountApiRequest.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MICRO_DEPOSIT": .microDeposit
            case "PRENOTE": .prenote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .microDeposit: "MICRO_DEPOSIT"
        case .prenote: "PRENOTE"
        case .other(let value): value
        }
    }
}

extension Lithic.BankVerifiedCreateBankAccountApiRequest.OwnerType {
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

extension Lithic.BankVerifiedCreateBankAccountApiRequest.TypeValue {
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

extension Lithic.BankVerifiedCreateBankAccountApiRequest {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case microDeposit
        case prenote
        case other(String)
    }
}

extension Lithic.BankVerifiedCreateBankAccountApiRequest {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}

extension Lithic.BankVerifiedCreateBankAccountApiRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Lithic.BankVerifiedCreateBankAccountApiRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "verificationMethod": verificationMethod as Any,
                "ownerType": ownerType as Any,
                "owner": owner as Any,
                "type": type as Any,
                "routingNumber": routingNumber as Any,
                "accountNumber": "hidden",
                "country": country as Any,
                "currency": currency as Any,
                "financialAccountToken": financialAccountToken as Any,
                "accountToken": accountToken as Any,
                "companyId": companyId as Any,
                "doingBusinessAs": doingBusinessAs as Any,
                "dob": dob as Any,
                "userDefinedId": userDefinedId as Any,
                "name": name as Any,
                "verificationEnforcement": verificationEnforcement as Any,
                "address": address as Any,
            ],
            displayStyle: .struct
        )
    }
}
