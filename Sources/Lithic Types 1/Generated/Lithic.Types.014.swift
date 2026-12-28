public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOrderResponse: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Lithic.BulkOrderResponse.Status
        public var shippingAddress: JSON
        public var shippingMethod: Lithic.BulkOrderResponse.ShippingMethod
        public var cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customerProductId: String?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Lithic.BulkOrderResponse.Status,
            shippingAddress: JSON,
            shippingMethod: Lithic.BulkOrderResponse.ShippingMethod,
            cardTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customerProductId: String? = nil
        ) {
            self.token = token
            self.status = status
            self.shippingAddress = shippingAddress
            self.shippingMethod = shippingMethod
            self.cardTokens = cardTokens
            self.created = created
            self.updated = updated
            self.customerProductId = customerProductId
        }
    }
}

extension Lithic.BulkOrderResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "LOCKED": .locked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .locked: "LOCKED"
        case .other(let value): value
        }
    }
}

extension Lithic.BulkOrderResponse.ShippingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BULK_EXPEDITED": .bulkExpedited
            case "BULK_PRIORITY": .bulkPriority
            case "BULK_2_DAY": .bulk2Day
            case "BULK_EXPRESS": .bulkExpress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bulkExpedited: "BULK_EXPEDITED"
        case .bulkPriority: "BULK_PRIORITY"
        case .bulk2Day: "BULK_2_DAY"
        case .bulkExpress: "BULK_EXPRESS"
        case .other(let value): value
        }
    }
}

extension Lithic.BulkOrderResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case locked
        case other(String)
    }
}

extension Lithic.BulkOrderResponse {
    public enum ShippingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bulkExpedited
        case bulkPriority
        case bulk2Day
        case bulkExpress
        case other(String)
    }
}
