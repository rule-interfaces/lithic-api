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

extension LithicContracts1.V1.AccountHolders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            func get(accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> LithicContracts1.V1.AccountHolders.Documents.Reply.GetAccountHolderToken
            func create(
                accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts1.V1.AccountHolders.Documents.Request.Create
            ) async throws(Lithic.Failure) -> Lithic.Document
            func get(accountHolderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, documentToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.Document
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Documents: HTTP.Interface {}

extension LithicContracts1.V1.AccountHolders.Documents.GetAccountHolderToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account_holders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "documents"
    }
}

extension LithicContracts1.V1.AccountHolders.Documents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account_holders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "documents"
        HTTP.Body.json(LithicContracts1.V1.AccountHolders.Documents.Request.Create.self)
    }
}

extension LithicContracts1.V1.AccountHolders.Documents.GetAccountHolderTokenDocumentToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account_holders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "documents"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.AccountHolders.Documents {
    public enum Request {}
}

extension LithicContracts1.V1.AccountHolders.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var documentType: LithicContracts1.V1.AccountHolders.Documents.Request.Create.DocumentType
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(documentType: LithicContracts1.V1.AccountHolders.Documents.Request.Create.DocumentType, entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.documentType = documentType
            self.entityToken = entityToken
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Documents {
    public enum Reply {}
}

extension LithicContracts1.V1.AccountHolders.Documents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountHolderToken: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.Document]?

        public init(data: [Lithic.Document]? = nil) {
            self.data = data
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Documents.Request.Create.DocumentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EIN_LETTER": .einLetter
            case "TAX_RETURN": .taxReturn
            case "OPERATING_AGREEMENT": .operatingAgreement
            case "CERTIFICATE_OF_FORMATION": .certificateOfFormation
            case "DRIVERS_LICENSE": .driversLicense
            case "PASSPORT": .passport
            case "PASSPORT_CARD": .passportCard
            case "CERTIFICATE_OF_GOOD_STANDING": .certificateOfGoodStanding
            case "ARTICLES_OF_INCORPORATION": .articlesOfIncorporation
            case "ARTICLES_OF_ORGANIZATION": .articlesOfOrganization
            case "BYLAWS": .bylaws
            case "GOVERNMENT_BUSINESS_LICENSE": .governmentBusinessLicense
            case "PARTNERSHIP_AGREEMENT": .partnershipAgreement
            case "SS4_FORM": .ss4Form
            case "BANK_STATEMENT": .bankStatement
            case "UTILITY_BILL_STATEMENT": .utilityBillStatement
            case "SSN_CARD": .ssnCard
            case "ITIN_LETTER": .itinLetter
            case "FINCEN_BOI_REPORT": .fincenBoiReport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .einLetter: "EIN_LETTER"
        case .taxReturn: "TAX_RETURN"
        case .operatingAgreement: "OPERATING_AGREEMENT"
        case .certificateOfFormation: "CERTIFICATE_OF_FORMATION"
        case .driversLicense: "DRIVERS_LICENSE"
        case .passport: "PASSPORT"
        case .passportCard: "PASSPORT_CARD"
        case .certificateOfGoodStanding: "CERTIFICATE_OF_GOOD_STANDING"
        case .articlesOfIncorporation: "ARTICLES_OF_INCORPORATION"
        case .articlesOfOrganization: "ARTICLES_OF_ORGANIZATION"
        case .bylaws: "BYLAWS"
        case .governmentBusinessLicense: "GOVERNMENT_BUSINESS_LICENSE"
        case .partnershipAgreement: "PARTNERSHIP_AGREEMENT"
        case .ss4Form: "SS4_FORM"
        case .bankStatement: "BANK_STATEMENT"
        case .utilityBillStatement: "UTILITY_BILL_STATEMENT"
        case .ssnCard: "SSN_CARD"
        case .itinLetter: "ITIN_LETTER"
        case .fincenBoiReport: "FINCEN_BOI_REPORT"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.AccountHolders.Documents.Request.Create {
    public enum DocumentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case einLetter
        case taxReturn
        case operatingAgreement
        case certificateOfFormation
        case driversLicense
        case passport
        case passportCard
        case certificateOfGoodStanding
        case articlesOfIncorporation
        case articlesOfOrganization
        case bylaws
        case governmentBusinessLicense
        case partnershipAgreement
        case ss4Form
        case bankStatement
        case utilityBillStatement
        case ssnCard
        case itinLetter
        case fincenBoiReport
        case other(String)
    }
}
