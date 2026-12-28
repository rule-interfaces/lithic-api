public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosEntryMode: Hashable, Sendable, JSON.Coded {
        public var card: Lithic.PosEntryMode.Card
        public var cardholder: Lithic.PosEntryMode.Cardholder
        public var pan: Lithic.PosEntryMode.Pan
        public var pinEntered: Bool

        public init(card: Lithic.PosEntryMode.Card, cardholder: Lithic.PosEntryMode.Cardholder, pan: Lithic.PosEntryMode.Pan, pinEntered: Bool) {
            self.card = card
            self.cardholder = cardholder
            self.pan = pan
            self.pinEntered = pinEntered
        }
    }
}

extension Lithic.PosEntryMode.Card {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_PRESENT": .notPresent
            case "PREAUTHORIZED": .preauthorized
            case "PRESENT": .present
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notPresent: "NOT_PRESENT"
        case .preauthorized: "PREAUTHORIZED"
        case .present: "PRESENT"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.PosEntryMode.Cardholder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFERRED_BILLING": .deferredBilling
            case "ELECTRONIC_ORDER": .electronicOrder
            case "INSTALLMENT": .installment
            case "MAIL_ORDER": .mailOrder
            case "NOT_PRESENT": .notPresent
            case "PREAUTHORIZED": .preauthorized
            case "PRESENT": .present
            case "REOCCURRING": .reoccurring
            case "TELEPHONE_ORDER": .telephoneOrder
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deferredBilling: "DEFERRED_BILLING"
        case .electronicOrder: "ELECTRONIC_ORDER"
        case .installment: "INSTALLMENT"
        case .mailOrder: "MAIL_ORDER"
        case .notPresent: "NOT_PRESENT"
        case .preauthorized: "PREAUTHORIZED"
        case .present: "PRESENT"
        case .reoccurring: "REOCCURRING"
        case .telephoneOrder: "TELEPHONE_ORDER"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Lithic.PosEntryMode.Pan {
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
            case "UNKNOWN": .unknown
            case "UNSPECIFIED": .unspecified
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
        case .unknown: "UNKNOWN"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension Lithic.PosEntryMode {
    public enum Card: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notPresent
        case preauthorized
        case present
        case unknown
        case other(String)
    }
}

extension Lithic.PosEntryMode {
    public enum Cardholder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deferredBilling
        case electronicOrder
        case installment
        case mailOrder
        case notPresent
        case preauthorized
        case present
        case reoccurring
        case telephoneOrder
        case unknown
        case other(String)
    }
}

extension Lithic.PosEntryMode {
    public enum Pan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case unknown
        case unspecified
        case other(String)
    }
}
