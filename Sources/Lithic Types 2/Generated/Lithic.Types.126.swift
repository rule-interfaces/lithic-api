public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake)
    public struct VisaNetworkSpecificData: Hashable, Sendable, JSON.Coded {
        public var businessApplicationIdentifier: String?

        public init(businessApplicationIdentifier: String? = nil) {
            self.businessApplicationIdentifier = businessApplicationIdentifier
        }
    }
}
