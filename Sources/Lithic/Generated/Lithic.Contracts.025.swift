public import Coder
public import IETF_RFC_3339
public import JSON
public import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct CardBulkOrders: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var cardBulkOrders: Lithic.Path.V1.CardBulkOrders { .init(contract: contract) }
}

extension Lithic.Path.V1.CardBulkOrders {
    public func list(
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: String? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> LithicContracts1.V1.CardBulkOrders.Reply.List {
        try await self.contract.v1.cardBulkOrders.list(
            LithicContracts1.V1.CardBulkOrders.Request.ListQuery(begin: begin, end: end, endingBefore: endingBefore, pageSize: pageSize, startingAfter: startingAfter)
        )
    }

    public func create(
        shippingAddress: JSON,
        shippingMethod: LithicContracts1.V1.CardBulkOrders.Request.Create.ShippingMethod,
        customerProductId: String
    ) async throws(Lithic.Failure) -> Lithic.BulkOrderResponse {
        try await self.contract.v1.cardBulkOrders.create(
            LithicContracts1.V1.CardBulkOrders.Request.Create(shippingAddress: shippingAddress, shippingMethod: shippingMethod, customerProductId: customerProductId)
        )
    }
}
