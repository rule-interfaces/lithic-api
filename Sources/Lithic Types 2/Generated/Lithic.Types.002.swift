public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponse: Hashable, Sendable, JSON.Coded {
        public var accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: Lithic.EntityResponse.TypeValue
        public var status: Lithic.EntityResponse.Status
        public var address: Lithic.EntityAddress
        public var firstName: String?
        public var lastName: String?
        public var email: String?
        public var phoneNumber: String?
        public var dob: String?

        public init(
            accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Lithic.EntityResponse.TypeValue,
            status: Lithic.EntityResponse.Status,
            address: Lithic.EntityAddress,
            firstName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            phoneNumber: String? = nil,
            dob: String? = nil
        ) {
            self.accountHolderToken = accountHolderToken
            self.token = token
            self.type = type
            self.status = status
            self.address = address
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.phoneNumber = phoneNumber
            self.dob = dob
        }
    }
}

extension Lithic.EntityResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BENEFICIAL_OWNER_INDIVIDUAL": .beneficialOwnerIndividual
            case "CONTROL_PERSON": .controlPerson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beneficialOwnerIndividual: "BENEFICIAL_OWNER_INDIVIDUAL"
        case .controlPerson: "CONTROL_PERSON"
        case .other(let value): value
        }
    }
}

extension Lithic.EntityResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "INACTIVE": .inactive
            case "PENDING_REVIEW": .pendingReview
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .inactive: "INACTIVE"
        case .pendingReview: "PENDING_REVIEW"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Lithic.EntityResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beneficialOwnerIndividual
        case controlPerson
        case other(String)
    }
}

extension Lithic.EntityResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case inactive
        case pendingReview
        case rejected
        case other(String)
    }
}
