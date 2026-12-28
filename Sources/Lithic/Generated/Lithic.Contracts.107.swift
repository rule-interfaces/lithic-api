public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lithic_Contracts_3
public import Lithic_Types
public import Lithic_Types_2

extension Lithic.Path.V1 {
    public struct FundingEvents: Sendable {
        package let contract: LithicContracts.API
    }
}

extension Lithic.Path.V1 {
    public var fundingEvents: Lithic.Path.V1.FundingEvents { .init(contract: contract) }
}

extension Lithic.Path.V1.FundingEvents {
    public func list(
        begin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingBefore: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        networkSettlementDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        pageSize: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Lithic.Failure) -> Lithic.FundingEventResponses {
        try await self.contract.v1.fundingEvents.list(
            LithicContracts3.V1.FundingEvents.Request.ListQuery(
                begin: begin,
                end: end,
                endingBefore: endingBefore,
                networkSettlementDate: networkSettlementDate,
                pageSize: pageSize,
                startingAfter: startingAfter
            )
        )
    }
}
