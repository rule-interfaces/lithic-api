public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kyb: Hashable, Sendable, JSON.Coded {
        public var beneficialOwnerIndividuals: [Lithic.KybIndividual]
        public var businessEntity: Lithic.BusinessEntity
        public var controlPerson: Lithic.KybIndividual
        public var natureOfBusiness: String
        public var tosTimestamp: String
        public var workflow: Lithic.Kyb.Workflow
        public var externalId: String?
        public var kybPassedTimestamp: String?
        public var naicsCode: String?
        public var websiteUrl: String?

        public init(
            beneficialOwnerIndividuals: [Lithic.KybIndividual],
            businessEntity: Lithic.BusinessEntity,
            controlPerson: Lithic.KybIndividual,
            natureOfBusiness: String,
            tosTimestamp: String,
            workflow: Lithic.Kyb.Workflow,
            externalId: String? = nil,
            kybPassedTimestamp: String? = nil,
            naicsCode: String? = nil,
            websiteUrl: String? = nil
        ) {
            self.beneficialOwnerIndividuals = beneficialOwnerIndividuals
            self.businessEntity = businessEntity
            self.controlPerson = controlPerson
            self.natureOfBusiness = natureOfBusiness
            self.tosTimestamp = tosTimestamp
            self.workflow = workflow
            self.externalId = externalId
            self.kybPassedTimestamp = kybPassedTimestamp
            self.naicsCode = naicsCode
            self.websiteUrl = websiteUrl
        }
    }
}

extension Lithic.Kyb.Workflow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KYB_BASIC": .kybBasic
            case "KYB_BYO": .kybByo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kybBasic: "KYB_BASIC"
        case .kybByo: "KYB_BYO"
        case .other(let value): value
        }
    }
}

extension Lithic.Kyb {
    public enum Workflow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kybBasic
        case kybByo
        case other(String)
    }
}
