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
    public struct FundingEventResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var collectionTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var previousHighWatermark: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var highWatermark: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var collectionResourceType: Lithic.FundingEventResponse.CollectionResourceType
        public var networkSettlementSummary: [Lithic.FundingEventSettlement]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            collectionTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            previousHighWatermark: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            highWatermark: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            collectionResourceType: Lithic.FundingEventResponse.CollectionResourceType,
            networkSettlementSummary: [Lithic.FundingEventSettlement],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.token = token
            self.collectionTokens = collectionTokens
            self.previousHighWatermark = previousHighWatermark
            self.highWatermark = highWatermark
            self.collectionResourceType = collectionResourceType
            self.networkSettlementSummary = networkSettlementSummary
            self.created = created
            self.updated = updated
        }
    }
}

extension Lithic.FundingEventResponse.CollectionResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOK_TRANSFER": .bookTransfer
            case "PAYMENT": .payment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bookTransfer: "BOOK_TRANSFER"
        case .payment: "PAYMENT"
        case .other(let value): value
        }
    }
}

extension Lithic.FundingEventResponse {
    public enum CollectionResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bookTransfer
        case payment
        case other(String)
    }
}
