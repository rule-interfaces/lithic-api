import Lithic_Contracts_3
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.FundingEvent {
    public struct Details: Sendable {
        package let contract: LithicContracts.API
        package let fundingEventToken: String
    }
}

extension Lithic.Path.V1.FundingEvent {
    public var details: Lithic.Path.V1.FundingEvent.Details { .init(contract: contract, fundingEventToken: fundingEventToken) }
}

extension Lithic.Path.V1.FundingEvent.Details {
    public func get() async throws(Lithic.Failure) -> Lithic.FundingEventDetailsResponse { try await self.contract.v1.fundingEvents.details.get(fundingEventToken: self.fundingEventToken) }
}
