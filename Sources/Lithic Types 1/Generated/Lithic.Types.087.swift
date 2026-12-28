public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxData: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var exempt: Lithic.TaxData.Exempt?
        public var merchantTaxId: String?

        public init(amount: Int64? = nil, exempt: Lithic.TaxData.Exempt? = nil, merchantTaxId: String? = nil) {
            self.amount = amount
            self.exempt = exempt
            self.merchantTaxId = merchantTaxId
        }
    }
}

extension Lithic.TaxData.Exempt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TAX_INCLUDED": .taxIncluded
            case "TAX_NOT_INCLUDED": .taxNotIncluded
            case "NOT_SUPPORTED": .notSupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taxIncluded: "TAX_INCLUDED"
        case .taxNotIncluded: "TAX_NOT_INCLUDED"
        case .notSupported: "NOT_SUPPORTED"
        case .other(let value): value
        }
    }
}

extension Lithic.TaxData {
    public enum Exempt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxIncluded
        case taxNotIncluded
        case notSupported
        case other(String)
    }
}
