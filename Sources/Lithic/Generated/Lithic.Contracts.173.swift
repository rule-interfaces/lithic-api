import Lithic_Contracts_3
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct FundingEvent: Sendable {
        package let contract: LithicContracts.API
        package let fundingEventToken: String
    }
}

extension Lithic.Path.V1 {
    public func fundingEvent(_ fundingEventToken: String) -> Lithic.Path.V1.FundingEvent { .init(contract: contract, fundingEventToken: fundingEventToken) }
}

extension Lithic.Path.V1.FundingEvent {
    public func get() async throws(Lithic.Failure) -> Lithic.FundingEventResponse { try await self.contract.v1.fundingEvents.get(fundingEventToken: self.fundingEventToken) }
}
