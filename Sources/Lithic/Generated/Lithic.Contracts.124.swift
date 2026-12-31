public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1 {
    public struct CardBulkOrder: Sendable {
        package let contract: LithicContracts.API
        package let bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1 {
    public func cardBulkOrder(_ bulkOrderToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Lithic.Path.V1.CardBulkOrder { .init(contract: contract, bulkOrderToken: bulkOrderToken) }
}

extension Lithic.Path.V1.CardBulkOrder {
    public func get() async throws(Lithic.Failure) -> Lithic.BulkOrderResponse { try await self.contract.v1.cardBulkOrders.get(bulkOrderToken: self.bulkOrderToken) }

    public func update() async throws(Lithic.Failure) -> Lithic.BulkOrderResponse {
        try await self.contract.v1.cardBulkOrders.update(bulkOrderToken: self.bulkOrderToken, LithicContracts1.V1.CardBulkOrders.Request.Update())
    }
}
