public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension LithicContracts1.V1.AccountHolders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            func create(
                accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.AccountHolders.Entities.Request.Create
            ) async throws(Lithic.Failure) -> Lithic.CreateEntityResponse
            func delete(accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.EntityResponse
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Entities: HTTP.Interface {}

extension LithicContracts1.V1.AccountHolders.Entities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account_holders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "entities"
        HTTP.Body.json(LithicContracts1.V1.AccountHolders.Entities.Request.Create.self)
    }
}

extension LithicContracts1.V1.AccountHolders.Entities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/account_holders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "entities"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.AccountHolders.Entities {
    public enum Request {}
}

extension LithicContracts1.V1.AccountHolders.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: Lithic.EntityAddress
        public var dob: String
        public var email: String
        public var firstName: String
        public var lastName: String
        public var phoneNumber: String
        public var governmentId: String
        public var type: LithicContracts1.V1.AccountHolders.Entities.Request.Create.TypeValue

        public init(
            address: Lithic.EntityAddress,
            dob: String,
            email: String,
            firstName: String,
            lastName: String,
            phoneNumber: String,
            governmentId: String,
            type: LithicContracts1.V1.AccountHolders.Entities.Request.Create.TypeValue
        ) {
            self.address = address
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.phoneNumber = phoneNumber
            self.governmentId = governmentId
            self.type = type
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Entities.Request.Create.TypeValue {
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

extension LithicContracts1.V1.AccountHolders.Entities.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beneficialOwnerIndividual
        case controlPerson
        case other(String)
    }
}

extension LithicContracts1.V1.AccountHolders.Entities.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "address": address as Any,
                "dob": dob as Any,
                "email": email as Any,
                "firstName": firstName as Any,
                "lastName": lastName as Any,
                "phoneNumber": phoneNumber as Any,
                "governmentId": "hidden",
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}
