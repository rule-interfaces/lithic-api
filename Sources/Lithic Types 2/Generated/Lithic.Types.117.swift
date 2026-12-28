public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkSpecificData: Hashable, Sendable, JSON.Coded {
        public var mastercard: Lithic.MastercardNetworkSpecificData
        public var visa: Lithic.VisaNetworkSpecificData

        public init(mastercard: Lithic.MastercardNetworkSpecificData, visa: Lithic.VisaNetworkSpecificData) {
            self.mastercard = mastercard
            self.visa = visa
        }
    }
}
