public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KycPatchRequest: Hashable, Sendable, JSON.Coded {
        public var individual: Lithic.KycIndividualPatch?
        public var externalId: String?

        public init(individual: Lithic.KycIndividualPatch? = nil, externalId: String? = nil) {
            self.individual = individual
            self.externalId = externalId
        }
    }
}
