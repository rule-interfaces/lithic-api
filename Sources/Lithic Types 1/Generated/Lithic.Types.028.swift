public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTotal: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var network: Lithic.NetworkTotal.Network
        public var institutionId: String
        public var settlementInstitutionId: String
        public var settlementService: String
        public var reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var networkReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var lithicReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var expectedValueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var currency: String
        public var isComplete: Bool
        public var amounts: Lithic.NetworkTotal.Amounts
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var cycle: Int64?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            network: Lithic.NetworkTotal.Network,
            institutionId: String,
            settlementInstitutionId: String,
            settlementService: String,
            reportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            networkReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            lithicReportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            expectedValueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            currency: String,
            isComplete: Bool,
            amounts: Lithic.NetworkTotal.Amounts,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cycle: Int64? = nil
        ) {
            self.token = token
            self.network = network
            self.institutionId = institutionId
            self.settlementInstitutionId = settlementInstitutionId
            self.settlementService = settlementService
            self.reportDate = reportDate
            self.networkReportDate = networkReportDate
            self.lithicReportDate = lithicReportDate
            self.expectedValueDate = expectedValueDate
            self.currency = currency
            self.isComplete = isComplete
            self.amounts = amounts
            self.created = created
            self.updated = updated
            self.cycle = cycle
        }
    }
}

extension Lithic.NetworkTotal.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLPOINT": .allpoint
            case "AMEX": .amex
            case "VISA": .visa
            case "MASTERCARD": .mastercard
            case "MAESTRO": .maestro
            case "INTERLINK": .interlink
            case "MONEYPASS": .moneypass
            case "NYCE": .nyce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allpoint: "ALLPOINT"
        case .amex: "AMEX"
        case .visa: "VISA"
        case .mastercard: "MASTERCARD"
        case .maestro: "MAESTRO"
        case .interlink: "INTERLINK"
        case .moneypass: "MONEYPASS"
        case .nyce: "NYCE"
        case .other(let value): value
        }
    }
}

extension Lithic.NetworkTotal {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allpoint
        case amex
        case visa
        case mastercard
        case maestro
        case interlink
        case moneypass
        case nyce
        case other(String)
    }
}

extension Lithic.NetworkTotal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amounts: Hashable, Sendable, JSON.Coded {
        public var grossSettlement: Int64
        public var interchangeFees: Int64
        public var netSettlement: Int64
        public var visaCharges: Int64?

        public init(grossSettlement: Int64, interchangeFees: Int64, netSettlement: Int64, visaCharges: Int64? = nil) {
            self.grossSettlement = grossSettlement
            self.interchangeFees = interchangeFees
            self.netSettlement = netSettlement
            self.visaCharges = visaCharges
        }
    }
}
