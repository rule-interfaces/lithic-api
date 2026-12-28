public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenInfo: Hashable, Sendable, JSON.Coded {
        public var walletType: Lithic.TokenInfo.WalletType

        public init(walletType: Lithic.TokenInfo.WalletType) {
            self.walletType = walletType
        }
    }
}

extension Lithic.TokenInfo.WalletType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPLE_PAY": .applePay
            case "GOOGLE_PAY": .googlePay
            case "MASTERPASS": .masterpass
            case "MERCHANT": .merchant
            case "OTHER": .other
            case "SAMSUNG_PAY": .samsungPay
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "APPLE_PAY"
        case .googlePay: "GOOGLE_PAY"
        case .masterpass: "MASTERPASS"
        case .merchant: "MERCHANT"
        case .other: "OTHER"
        case .samsungPay: "SAMSUNG_PAY"
        case .otherValue(let value): value
        }
    }
}

extension Lithic.TokenInfo {
    public enum WalletType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case googlePay
        case masterpass
        case merchant
        case other
        case samsungPay
        case otherValue(String)
    }
}
