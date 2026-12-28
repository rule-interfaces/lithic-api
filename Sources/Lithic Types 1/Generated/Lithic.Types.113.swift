public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendVelocityFilters: Hashable, Sendable, JSON.Coded {
        public var includeMccs: [String]?
        public var excludeMccs: [String]?
        public var includeCountries: [String]?
        public var excludeCountries: [String]?
        public var includePanEntryModes: [Lithic.SpendVelocityFilters.IncludePanEntryModes]?
        public var includeTags: [String: String]?
        public var excludeTags: [String: String]?

        public init(
            includeMccs: [String]? = nil,
            excludeMccs: [String]? = nil,
            includeCountries: [String]? = nil,
            excludeCountries: [String]? = nil,
            includePanEntryModes: [Lithic.SpendVelocityFilters.IncludePanEntryModes]? = nil,
            includeTags: [String: String]? = nil,
            excludeTags: [String: String]? = nil
        ) {
            self.includeMccs = includeMccs
            self.excludeMccs = excludeMccs
            self.includeCountries = includeCountries
            self.excludeCountries = excludeCountries
            self.includePanEntryModes = includePanEntryModes
            self.includeTags = includeTags
            self.excludeTags = excludeTags
        }
    }
}

extension Lithic.SpendVelocityFilters.IncludePanEntryModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO_ENTRY": .autoEntry
            case "BAR_CODE": .barCode
            case "CONTACTLESS": .contactless
            case "CREDENTIAL_ON_FILE": .credentialOnFile
            case "ECOMMERCE": .ecommerce
            case "ERROR_KEYED": .errorKeyed
            case "ERROR_MAGNETIC_STRIPE": .errorMagneticStripe
            case "ICC": .icc
            case "KEY_ENTERED": .keyEntered
            case "MAGNETIC_STRIPE": .magneticStripe
            case "MANUAL": .manual
            case "OCR": .ocr
            case "SECURE_CARDLESS": .secureCardless
            case "UNSPECIFIED": .unspecified
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoEntry: "AUTO_ENTRY"
        case .barCode: "BAR_CODE"
        case .contactless: "CONTACTLESS"
        case .credentialOnFile: "CREDENTIAL_ON_FILE"
        case .ecommerce: "ECOMMERCE"
        case .errorKeyed: "ERROR_KEYED"
        case .errorMagneticStripe: "ERROR_MAGNETIC_STRIPE"
        case .icc: "ICC"
        case .keyEntered: "KEY_ENTERED"
        case .magneticStripe: "MAGNETIC_STRIPE"
        case .manual: "MANUAL"
        case .ocr: "OCR"
        case .secureCardless: "SECURE_CARDLESS"
        case .unspecified: "UNSPECIFIED"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.SpendVelocityFilters {
    public enum IncludePanEntryModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoEntry
        case barCode
        case contactless
        case credentialOnFile
        case ecommerce
        case errorKeyed
        case errorMagneticStripe
        case icc
        case keyEntered
        case magneticStripe
        case manual
        case ocr
        case secureCardless
        case unspecified
        case unknown
        case other(String)
    }
}
