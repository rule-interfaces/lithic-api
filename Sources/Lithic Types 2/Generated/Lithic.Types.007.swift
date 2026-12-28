public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KycExempt: Hashable, Sendable, JSON.Coded {
        public var address: Lithic.Address
        public var email: String
        public var firstName: String
        public var kycExemptionType: Lithic.KycExempt.KycExemptionType
        public var lastName: String
        public var phoneNumber: String
        public let workflow: Lithic.KycExempt.Workflow
        public var businessAccountToken: String?
        public var externalId: String?

        public init(
            address: Lithic.Address,
            email: String,
            firstName: String,
            kycExemptionType: Lithic.KycExempt.KycExemptionType,
            lastName: String,
            phoneNumber: String,
            businessAccountToken: String? = nil,
            externalId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.firstName = firstName
            self.kycExemptionType = kycExemptionType
            self.lastName = lastName
            self.phoneNumber = phoneNumber
            self.businessAccountToken = businessAccountToken
            self.externalId = externalId
            self.workflow = .kycExempt
        }

        private init(
            address: Lithic.Address,
            email: String,
            firstName: String,
            kycExemptionType: Lithic.KycExempt.KycExemptionType,
            lastName: String,
            phoneNumber: String,
            workflow: Lithic.KycExempt.Workflow,
            businessAccountToken: String?,
            externalId: String?
        ) {
            self.address = address
            self.email = email
            self.firstName = firstName
            self.kycExemptionType = kycExemptionType
            self.lastName = lastName
            self.phoneNumber = phoneNumber
            self.workflow = workflow
            self.businessAccountToken = businessAccountToken
            self.externalId = externalId
        }
    }
}

extension Lithic.KycExempt.KycExemptionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZED_USER": .authorizedUser
            case "PREPAID_CARD_USER": .prepaidCardUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizedUser: "AUTHORIZED_USER"
        case .prepaidCardUser: "PREPAID_CARD_USER"
        case .other(let value): value
        }
    }
}

extension Lithic.KycExempt.Workflow {
    public var description: String { rawValue }
}

extension Lithic.KycExempt {
    public enum KycExemptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizedUser
        case prepaidCardUser
        case other(String)
    }
}

extension Lithic.KycExempt {
    public enum Workflow: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kycExempt = "KYC_EXEMPT"
    }
}
