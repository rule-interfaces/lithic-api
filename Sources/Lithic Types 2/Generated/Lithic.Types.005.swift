public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KybDelegated: Hashable, Sendable, JSON.Coded {
        public var businessEntity: Lithic.KybDelegatedBusinessEntity
        public var beneficialOwnerIndividuals: [Lithic.KybDelegatedIndividual]?
        public var controlPerson: Lithic.KybDelegatedIndividual?
        public var externalId: String?
        public var naicsCode: String?
        public var natureOfBusiness: String?
        public var tosTimestamp: String?
        public var websiteUrl: String?
        public var workflow: String?

        public init(
            businessEntity: Lithic.KybDelegatedBusinessEntity,
            beneficialOwnerIndividuals: [Lithic.KybDelegatedIndividual]? = nil,
            controlPerson: Lithic.KybDelegatedIndividual? = nil,
            externalId: String? = nil,
            naicsCode: String? = nil,
            natureOfBusiness: String? = nil,
            tosTimestamp: String? = nil,
            websiteUrl: String? = nil,
            workflow: String? = nil
        ) {
            self.businessEntity = businessEntity
            self.beneficialOwnerIndividuals = beneficialOwnerIndividuals
            self.controlPerson = controlPerson
            self.externalId = externalId
            self.naicsCode = naicsCode
            self.natureOfBusiness = natureOfBusiness
            self.tosTimestamp = tosTimestamp
            self.websiteUrl = websiteUrl
            self.workflow = workflow
        }
    }
}
