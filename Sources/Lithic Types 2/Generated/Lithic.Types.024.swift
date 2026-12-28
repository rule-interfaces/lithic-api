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
    public struct ExternallyVerifiedCreateBankAccountApiRequest: Hashable, Sendable, JSON.Coded {
        public let verificationMethod: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.VerificationMethod
        public var ownerType: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.OwnerType
        public var owner: String
        public var type: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.TypeValue
        public var routingNumber: String
        public var accountNumber: String
        public var country: String
        public var currency: String
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var companyId: String?
        public var doingBusinessAs: String?
        public var dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var userDefinedId: String?
        public var name: String?
        public var address: Lithic.ExternalBankAccountAddress?

        public init(
            ownerType: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.OwnerType,
            owner: String,
            type: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.TypeValue,
            routingNumber: String,
            accountNumber: String,
            country: String,
            currency: String,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            companyId: String? = nil,
            doingBusinessAs: String? = nil,
            dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            userDefinedId: String? = nil,
            name: String? = nil,
            address: Lithic.ExternalBankAccountAddress? = nil
        ) {
            self.ownerType = ownerType
            self.owner = owner
            self.type = type
            self.routingNumber = routingNumber
            self.accountNumber = accountNumber
            self.country = country
            self.currency = currency
            self.accountToken = accountToken
            self.companyId = companyId
            self.doingBusinessAs = doingBusinessAs
            self.dob = dob
            self.userDefinedId = userDefinedId
            self.name = name
            self.address = address
            self.verificationMethod = .externallyVerified
        }

        private init(
            verificationMethod: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.VerificationMethod,
            ownerType: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.OwnerType,
            owner: String,
            type: Lithic.ExternallyVerifiedCreateBankAccountApiRequest.TypeValue,
            routingNumber: String,
            accountNumber: String,
            country: String,
            currency: String,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            companyId: String?,
            doingBusinessAs: String?,
            dob: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?,
            userDefinedId: String?,
            name: String?,
            address: Lithic.ExternalBankAccountAddress?
        ) {
            self.verificationMethod = verificationMethod
            self.ownerType = ownerType
            self.owner = owner
            self.type = type
            self.routingNumber = routingNumber
            self.accountNumber = accountNumber
            self.country = country
            self.currency = currency
            self.accountToken = accountToken
            self.companyId = companyId
            self.doingBusinessAs = doingBusinessAs
            self.dob = dob
            self.userDefinedId = userDefinedId
            self.name = name
            self.address = address
        }
    }
}

extension Lithic.ExternallyVerifiedCreateBankAccountApiRequest.VerificationMethod {
    public var description: String { rawValue }
}

extension Lithic.ExternallyVerifiedCreateBankAccountApiRequest.OwnerType {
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

extension Lithic.ExternallyVerifiedCreateBankAccountApiRequest.TypeValue {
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

extension Lithic.ExternallyVerifiedCreateBankAccountApiRequest {
    public enum VerificationMethod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externallyVerified = "EXTERNALLY_VERIFIED"
    }
}

extension Lithic.ExternallyVerifiedCreateBankAccountApiRequest {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}

extension Lithic.ExternallyVerifiedCreateBankAccountApiRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Lithic.ExternallyVerifiedCreateBankAccountApiRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ownerType": ownerType as Any,
                "owner": owner as Any,
                "type": type as Any,
                "routingNumber": routingNumber as Any,
                "accountNumber": "hidden",
                "country": country as Any,
                "currency": currency as Any,
                "accountToken": accountToken as Any,
                "companyId": companyId as Any,
                "doingBusinessAs": doingBusinessAs as Any,
                "dob": dob as Any,
                "userDefinedId": userDefinedId as Any,
                "name": name as Any,
                "address": address as Any,
            ],
            displayStyle: .struct
        )
    }
}
