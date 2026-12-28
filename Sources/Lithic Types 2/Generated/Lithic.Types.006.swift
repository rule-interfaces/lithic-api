public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kyc: Hashable, Sendable, JSON.Coded {
        public var individual: Lithic.KycIndividual
        public var tosTimestamp: String
        public var workflow: Lithic.Kyc.Workflow
        public var externalId: String?
        public var kycPassedTimestamp: String?

        public init(individual: Lithic.KycIndividual, tosTimestamp: String, workflow: Lithic.Kyc.Workflow, externalId: String? = nil, kycPassedTimestamp: String? = nil) {
            self.individual = individual
            self.tosTimestamp = tosTimestamp
            self.workflow = workflow
            self.externalId = externalId
            self.kycPassedTimestamp = kycPassedTimestamp
        }
    }
}

extension Lithic.Kyc.Workflow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KYC_BASIC": .kycBasic
            case "KYC_BYO": .kycByo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kycBasic: "KYC_BASIC"
        case .kycByo: "KYC_BYO"
        case .other(let value): value
        }
    }
}

extension Lithic.Kyc {
    public enum Workflow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kycBasic
        case kycByo
        case other(String)
    }
}
