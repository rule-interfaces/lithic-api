public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostPaymentResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Lithic.PostPaymentResponse.Status
        public let family: Lithic.PostPaymentResponse.Family
        public var category: Lithic.PostPaymentResponse.Category
        public var result: Lithic.PostPaymentResponse.Result
        public var methodAttributes: Lithic.PostPaymentResponse.MethodAttributes
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var direction: Lithic.PostPaymentResponse.Direction
        public var source: Lithic.PostPaymentResponse.Source
        public var method: Lithic.PostPaymentResponse.Method
        public var settledAmount: Int64
        public var pendingAmount: Int64
        public var events: [Lithic.PaymentEvent]
        public var descriptor: String
        public var currency: String?
        public var externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var userDefinedId: String?
        public var expectedReleaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var relatedAccountTokens: Lithic.RelatedAccountTokens?
        public var type: Lithic.PostPaymentResponse.TypeValue?
        public var tags: [String: String]?
        public var balance: Lithic.Balance?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.PostPaymentResponse.Status,
            category: Lithic.PostPaymentResponse.Category,
            result: Lithic.PostPaymentResponse.Result,
            methodAttributes: Lithic.PostPaymentResponse.MethodAttributes,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            direction: Lithic.PostPaymentResponse.Direction,
            source: Lithic.PostPaymentResponse.Source,
            method: Lithic.PostPaymentResponse.Method,
            settledAmount: Int64,
            pendingAmount: Int64,
            events: [Lithic.PaymentEvent],
            descriptor: String,
            currency: String? = nil,
            externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            userDefinedId: String? = nil,
            expectedReleaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            relatedAccountTokens: Lithic.RelatedAccountTokens? = nil,
            type: Lithic.PostPaymentResponse.TypeValue? = nil,
            tags: [String: String]? = nil,
            balance: Lithic.Balance? = nil
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.category = category
            self.result = result
            self.methodAttributes = methodAttributes
            self.financialAccountToken = financialAccountToken
            self.direction = direction
            self.source = source
            self.method = method
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.events = events
            self.descriptor = descriptor
            self.currency = currency
            self.externalBankAccountToken = externalBankAccountToken
            self.blockchainRecipientToken = blockchainRecipientToken
            self.userDefinedId = userDefinedId
            self.expectedReleaseDate = expectedReleaseDate
            self.relatedAccountTokens = relatedAccountTokens
            self.type = type
            self.tags = tags
            self.balance = balance
            self.family = .payment
        }

        private init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Lithic.PostPaymentResponse.Status,
            family: Lithic.PostPaymentResponse.Family,
            category: Lithic.PostPaymentResponse.Category,
            result: Lithic.PostPaymentResponse.Result,
            methodAttributes: Lithic.PostPaymentResponse.MethodAttributes,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            direction: Lithic.PostPaymentResponse.Direction,
            source: Lithic.PostPaymentResponse.Source,
            method: Lithic.PostPaymentResponse.Method,
            settledAmount: Int64,
            pendingAmount: Int64,
            events: [Lithic.PaymentEvent],
            descriptor: String,
            currency: String?,
            externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            userDefinedId: String?,
            expectedReleaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?,
            relatedAccountTokens: Lithic.RelatedAccountTokens?,
            type: Lithic.PostPaymentResponse.TypeValue?,
            tags: [String: String]?,
            balance: Lithic.Balance?
        ) {
            self.token = token
            self.created = created
            self.updated = updated
            self.status = status
            self.family = family
            self.category = category
            self.result = result
            self.methodAttributes = methodAttributes
            self.financialAccountToken = financialAccountToken
            self.direction = direction
            self.source = source
            self.method = method
            self.settledAmount = settledAmount
            self.pendingAmount = pendingAmount
            self.events = events
            self.descriptor = descriptor
            self.currency = currency
            self.externalBankAccountToken = externalBankAccountToken
            self.blockchainRecipientToken = blockchainRecipientToken
            self.userDefinedId = userDefinedId
            self.expectedReleaseDate = expectedReleaseDate
            self.relatedAccountTokens = relatedAccountTokens
            self.type = type
            self.tags = tags
            self.balance = balance
        }
    }
}

extension Lithic.PostPaymentResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SETTLED": .settled
            case "DECLINED": .declined
            case "REVERSED": .reversed
            case "CANCELED": .canceled
            case "RETURNED": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .settled: "SETTLED"
        case .declined: "DECLINED"
        case .reversed: "REVERSED"
        case .canceled: "CANCELED"
        case .returned: "RETURNED"
        case .other(let value): value
        }
    }
}

extension Lithic.PostPaymentResponse.Family {
    public var description: String { rawValue }
}

extension Lithic.PostPaymentResponse.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH": .ach
            case "WIRE": .wire
            case "STABLECOIN": .stablecoin
            case "INTRA_BANK": .intraBank
            case "BALANCE_OR_FUNDING": .balanceOrFunding
            case "FEE": .fee
            case "REWARD": .reward
            case "ADJUSTMENT": .adjustment
            case "DERECOGNITION": .derecognition
            case "DISPUTE": .dispute
            case "CARD": .card
            case "EXTERNAL_ACH": .externalAch
            case "EXTERNAL_CHECK": .externalCheck
            case "EXTERNAL_FEDNOW": .externalFednow
            case "EXTERNAL_RTP": .externalRtp
            case "EXTERNAL_STABLECOIN": .externalStablecoin
            case "EXTERNAL_TRANSFER": .externalTransfer
            case "EXTERNAL_WIRE": .externalWire
            case "MANAGEMENT_ADJUSTMENT": .managementAdjustment
            case "MANAGEMENT_DISPUTE": .managementDispute
            case "MANAGEMENT_FEE": .managementFee
            case "MANAGEMENT_REWARD": .managementReward
            case "MANAGEMENT_DISBURSEMENT": .managementDisbursement
            case "HOLD": .hold
            case "PROGRAM_FUNDING": .programFunding
            case "PROGRAM_TRANSFER": .programTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ACH"
        case .wire: "WIRE"
        case .stablecoin: "STABLECOIN"
        case .intraBank: "INTRA_BANK"
        case .balanceOrFunding: "BALANCE_OR_FUNDING"
        case .fee: "FEE"
        case .reward: "REWARD"
        case .adjustment: "ADJUSTMENT"
        case .derecognition: "DERECOGNITION"
        case .dispute: "DISPUTE"
        case .card: "CARD"
        case .externalAch: "EXTERNAL_ACH"
        case .externalCheck: "EXTERNAL_CHECK"
        case .externalFednow: "EXTERNAL_FEDNOW"
        case .externalRtp: "EXTERNAL_RTP"
        case .externalStablecoin: "EXTERNAL_STABLECOIN"
        case .externalTransfer: "EXTERNAL_TRANSFER"
        case .externalWire: "EXTERNAL_WIRE"
        case .managementAdjustment: "MANAGEMENT_ADJUSTMENT"
        case .managementDispute: "MANAGEMENT_DISPUTE"
        case .managementFee: "MANAGEMENT_FEE"
        case .managementReward: "MANAGEMENT_REWARD"
        case .managementDisbursement: "MANAGEMENT_DISBURSEMENT"
        case .hold: "HOLD"
        case .programFunding: "PROGRAM_FUNDING"
        case .programTransfer: "PROGRAM_TRANSFER"
        case .other(let value): value
        }
    }
}

extension Lithic.PostPaymentResponse.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Lithic.PostPaymentResponse.MethodAttributes {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Lithic.has(json, ["sec_code"]) { return .achMethodAttributes(try Lithic.AchMethodAttributes.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["wire_network"]) { return .wireMethodAttributes(try Lithic.WireMethodAttributes.coder.parse(json: json)) }
                if json.isObject && Lithic.has(json, ["chain"]) { return .stablecoinMethodAttributes(try Lithic.StablecoinMethodAttributes.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .achMethodAttributes(let value): try Lithic.AchMethodAttributes.coder.json(value)
                case .wireMethodAttributes(let value): try Lithic.WireMethodAttributes.coder.json(value)
                case .stablecoinMethodAttributes(let value): try Lithic.StablecoinMethodAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.PostPaymentResponse.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension Lithic.PostPaymentResponse.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LITHIC": .lithic
            case "EXTERNAL": .external
            case "CUSTOMER": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lithic: "LITHIC"
        case .external: "EXTERNAL"
        case .customer: "CUSTOMER"
        case .other(let value): value
        }
    }
}

extension Lithic.PostPaymentResponse.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACH_NEXT_DAY": .achNextDay
            case "ACH_SAME_DAY": .achSameDay
            case "WIRE": .wire
            case "STABLECOIN": .stablecoin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achNextDay: "ACH_NEXT_DAY"
        case .achSameDay: "ACH_SAME_DAY"
        case .wire: "WIRE"
        case .stablecoin: "STABLECOIN"
        case .other(let value): value
        }
    }
}

extension Lithic.PostPaymentResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORIGINATION_CREDIT": .originationCredit
            case "ORIGINATION_DEBIT": .originationDebit
            case "RECEIPT_CREDIT": .receiptCredit
            case "RECEIPT_DEBIT": .receiptDebit
            case "WIRE_INBOUND_PAYMENT": .wireInboundPayment
            case "WIRE_INBOUND_ADMIN": .wireInboundAdmin
            case "WIRE_OUTBOUND_PAYMENT": .wireOutboundPayment
            case "WIRE_OUTBOUND_ADMIN": .wireOutboundAdmin
            case "WIRE_INBOUND_DRAWDOWN_REQUEST": .wireInboundDrawdownRequest
            case "STABLECOIN_INBOUND": .stablecoinInbound
            case "STABLECOIN_OUTBOUND": .stablecoinOutbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .originationCredit: "ORIGINATION_CREDIT"
        case .originationDebit: "ORIGINATION_DEBIT"
        case .receiptCredit: "RECEIPT_CREDIT"
        case .receiptDebit: "RECEIPT_DEBIT"
        case .wireInboundPayment: "WIRE_INBOUND_PAYMENT"
        case .wireInboundAdmin: "WIRE_INBOUND_ADMIN"
        case .wireOutboundPayment: "WIRE_OUTBOUND_PAYMENT"
        case .wireOutboundAdmin: "WIRE_OUTBOUND_ADMIN"
        case .wireInboundDrawdownRequest: "WIRE_INBOUND_DRAWDOWN_REQUEST"
        case .stablecoinInbound: "STABLECOIN_INBOUND"
        case .stablecoinOutbound: "STABLECOIN_OUTBOUND"
        case .other(let value): value
        }
    }
}

extension Lithic.PostPaymentResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case settled
        case declined
        case reversed
        case canceled
        case returned
        case other(String)
    }
}

extension Lithic.PostPaymentResponse {
    public enum Family: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payment = "PAYMENT"
    }
}

extension Lithic.PostPaymentResponse {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case wire
        case stablecoin
        case intraBank
        case balanceOrFunding
        case fee
        case reward
        case adjustment
        case derecognition
        case dispute
        case card
        case externalAch
        case externalCheck
        case externalFednow
        case externalRtp
        case externalStablecoin
        case externalTransfer
        case externalWire
        case managementAdjustment
        case managementDispute
        case managementFee
        case managementReward
        case managementDisbursement
        case hold
        case programFunding
        case programTransfer
        case other(String)
    }
}

extension Lithic.PostPaymentResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case declined
        case other(String)
    }
}

extension Lithic.PostPaymentResponse {
    public enum MethodAttributes: Hashable, Sendable, JSON.Coded {
        indirect case achMethodAttributes(Lithic.AchMethodAttributes)
        indirect case wireMethodAttributes(Lithic.WireMethodAttributes)
        indirect case stablecoinMethodAttributes(Lithic.StablecoinMethodAttributes)
        case other(JSON)
    }
}

extension Lithic.PostPaymentResponse {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension Lithic.PostPaymentResponse {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lithic
        case external
        case customer
        case other(String)
    }
}

extension Lithic.PostPaymentResponse {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achNextDay
        case achSameDay
        case wire
        case stablecoin
        case other(String)
    }
}

extension Lithic.PostPaymentResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case originationCredit
        case originationDebit
        case receiptCredit
        case receiptDebit
        case wireInboundPayment
        case wireInboundAdmin
        case wireOutboundPayment
        case wireOutboundAdmin
        case wireInboundDrawdownRequest
        case stablecoinInbound
        case stablecoinOutbound
        case other(String)
    }
}
