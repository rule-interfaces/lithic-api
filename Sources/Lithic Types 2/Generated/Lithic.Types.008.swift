public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KybPatchRequest: Hashable, Sendable, JSON.Coded {
        public var beneficialOwnerIndividuals: [Lithic.KybIndividualPatch]?
        public var businessEntity: Lithic.KybBusinessEntityPatch?
        public var controlPerson: Lithic.KybIndividualPatch?
        public var externalId: String?
        public var naicsCode: String?
        public var natureOfBusiness: String?
        public var websiteUrl: String?

        public init(
            beneficialOwnerIndividuals: [Lithic.KybIndividualPatch]? = nil,
            businessEntity: Lithic.KybBusinessEntityPatch? = nil,
            controlPerson: Lithic.KybIndividualPatch? = nil,
            externalId: String? = nil,
            naicsCode: String? = nil,
            natureOfBusiness: String? = nil,
            websiteUrl: String? = nil
        ) {
            self.beneficialOwnerIndividuals = beneficialOwnerIndividuals
            self.businessEntity = businessEntity
            self.controlPerson = controlPerson
            self.externalId = externalId
            self.naicsCode = naicsCode
            self.natureOfBusiness = natureOfBusiness
            self.websiteUrl = websiteUrl
        }
    }
}
