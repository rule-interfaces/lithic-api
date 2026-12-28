public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CardBulkOrders: CardBulkOrders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LithicContracts1.V1.CardBulkOrders.Request.ListQuery) async throws(Lithic.Failure) -> LithicContracts1.V1.CardBulkOrders.Reply.List
            func create(_ request: LithicContracts1.V1.CardBulkOrders.Request.Create) async throws(Lithic.Failure) -> Lithic.BulkOrderResponse
            func get(bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BulkOrderResponse
            func update(bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LithicContracts1.V1.CardBulkOrders.Request.Update) async throws(Lithic.Failure) -> Lithic.BulkOrderResponse
        }
    }
}

extension LithicContracts1.V1.CardBulkOrders: HTTP.Interface {}

extension LithicContracts1.V1.CardBulkOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/card_bulk_orders"
        HTTP.Query.form(LithicContracts1.V1.CardBulkOrders.Request.ListQuery.self)
    }
}

extension LithicContracts1.V1.CardBulkOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/card_bulk_orders"
        HTTP.Body.json(LithicContracts1.V1.CardBulkOrders.Request.Create.self)
    }
}

extension LithicContracts1.V1.CardBulkOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/card_bulk_orders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.CardBulkOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/card_bulk_orders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LithicContracts1.V1.CardBulkOrders.Request.Update.self)
    }
}

extension LithicContracts1.V1.CardBulkOrders {
    public enum Request {}
}

extension LithicContracts1.V1.CardBulkOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingBefore: String?
        public var pageSize: Int64?
        public var startingAfter: String?

        public init(
            begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingBefore: String? = nil,
            pageSize: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.begin = begin
            self.end = end
            self.endingBefore = endingBefore
            self.pageSize = pageSize
            self.startingAfter = startingAfter
        }
    }
}

extension LithicContracts1.V1.CardBulkOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shippingAddress: JSON
        public var shippingMethod: LithicContracts1.V1.CardBulkOrders.Request.Create.ShippingMethod
        public var customerProductId: String

        public init(shippingAddress: JSON, shippingMethod: LithicContracts1.V1.CardBulkOrders.Request.Create.ShippingMethod, customerProductId: String) {
            self.shippingAddress = shippingAddress
            self.shippingMethod = shippingMethod
            self.customerProductId = customerProductId
        }
    }
}

extension LithicContracts1.V1.CardBulkOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let status: LithicContracts1.V1.CardBulkOrders.Request.Update.Status

        public init() {
            self.status = .locked
        }

        private init(status: LithicContracts1.V1.CardBulkOrders.Request.Update.Status) {
            self.status = status
        }
    }
}

extension LithicContracts1.V1.CardBulkOrders {
    public enum Reply {}
}

extension LithicContracts1.V1.CardBulkOrders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Lithic.BulkOrderResponse]
        public var hasMore: Bool

        public init(data: [Lithic.BulkOrderResponse], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension LithicContracts1.V1.CardBulkOrders.Request.Create.ShippingMethod {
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

extension LithicContracts1.V1.CardBulkOrders.Request.Create {
    public enum ShippingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bulkExpedited
        case bulkPriority
        case bulk2Day
        case bulkExpress
        case other(String)
    }
}

extension LithicContracts1.V1.CardBulkOrders.Request.Update.Status {
    public var description: String { rawValue }
}

extension LithicContracts1.V1.CardBulkOrders.Request.Update {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case locked = "LOCKED"
    }
}
