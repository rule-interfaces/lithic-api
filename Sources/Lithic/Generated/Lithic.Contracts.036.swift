public import Coder
public import IETF_RFC_9562
import Lithic_Contracts_1
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1.Transactions.Event {
    public struct EnhancedCommercialData: Sendable {
        package let contract: LithicContracts.API
        package let eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.Transactions.Event {
    public var enhancedCommercialData: Lithic.Path.V1.Transactions.Event.EnhancedCommercialData { .init(contract: contract, eventToken: eventToken) }
}

extension Lithic.Path.V1.Transactions.Event.EnhancedCommercialData {
    public func get() async throws(Lithic.Failure) -> Lithic.EnhancedData { try await self.contract.v1.transactions.events.enhancedCommercialData.get(eventToken: self.eventToken) }
}
