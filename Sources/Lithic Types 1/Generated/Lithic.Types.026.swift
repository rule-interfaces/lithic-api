public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var secCode: Lithic.PaymentMethodRequestAttributes.SecCode
        public var achHoldPeriod: Int64?
        public var addenda: String?
        public var overrideCompanyName: String?

        public init(secCode: Lithic.PaymentMethodRequestAttributes.SecCode, achHoldPeriod: Int64? = nil, addenda: String? = nil, overrideCompanyName: String? = nil) {
            self.secCode = secCode
            self.achHoldPeriod = achHoldPeriod
            self.addenda = addenda
            self.overrideCompanyName = overrideCompanyName
        }
    }
}

extension Lithic.PaymentMethodRequestAttributes.SecCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CCD": .ccd
            case "PPD": .ppd
            case "WEB": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ccd: "CCD"
        case .ppd: "PPD"
        case .web: "WEB"
        case .other(let value): value
        }
    }
}

extension Lithic.PaymentMethodRequestAttributes {
    public enum SecCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ccd
        case ppd
        case web
        case other(String)
    }
}
