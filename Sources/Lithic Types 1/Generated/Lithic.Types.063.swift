public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchMethodAttributes: Hashable, Sendable, JSON.Coded {
        public var secCode: Lithic.AchMethodAttributes.SecCode
        public var returnReasonCode: String?
        public var achHoldPeriod: Int64?
        public var retries: Int64?
        public var companyId: String?
        public var receiptRoutingNumber: String?
        public var recipientName: String?
        public var traceNumbers: [String]?
        public var addenda: String?
        public var overrideCompanyName: String?

        public init(
            secCode: Lithic.AchMethodAttributes.SecCode,
            returnReasonCode: String? = nil,
            achHoldPeriod: Int64? = nil,
            retries: Int64? = nil,
            companyId: String? = nil,
            receiptRoutingNumber: String? = nil,
            recipientName: String? = nil,
            traceNumbers: [String]? = nil,
            addenda: String? = nil,
            overrideCompanyName: String? = nil
        ) {
            self.secCode = secCode
            self.returnReasonCode = returnReasonCode
            self.achHoldPeriod = achHoldPeriod
            self.retries = retries
            self.companyId = companyId
            self.receiptRoutingNumber = receiptRoutingNumber
            self.recipientName = recipientName
            self.traceNumbers = traceNumbers
            self.addenda = addenda
            self.overrideCompanyName = overrideCompanyName
        }
    }
}

extension Lithic.AchMethodAttributes.SecCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CCD": .ccd
            case "PPD": .ppd
            case "WEB": .web
            case "TEL": .tel
            case "CIE": .cie
            case "CTX": .ctx
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ccd: "CCD"
        case .ppd: "PPD"
        case .web: "WEB"
        case .tel: "TEL"
        case .cie: "CIE"
        case .ctx: "CTX"
        case .other(let value): value
        }
    }
}

extension Lithic.AchMethodAttributes {
    public enum SecCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ccd
        case ppd
        case web
        case tel
        case cie
        case ctx
        case other(String)
    }
}
