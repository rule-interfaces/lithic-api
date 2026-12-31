public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension Lithic.Path.V1.FinancialAccount {
    public struct InterestTierSchedule: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public var interestTierSchedule: Lithic.Path.V1.FinancialAccount.InterestTierSchedule { .init(contract: contract, financialAccountToken: financialAccountToken) }
}

extension Lithic.Path.V1.FinancialAccount.InterestTierSchedule {
    public func list(
        afterDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        beforeDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        forDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Lithic.Failure) -> Lithic.TierScheduleResponse {
        try await self.contract.v1.financialAccounts.interestTierSchedule.list(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.ListQuery(afterDate: afterDate, beforeDate: beforeDate, forDate: forDate)
        )
    }

    public func create(
        effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        creditProductToken: String,
        tierName: String? = nil,
        tierRates: JSON? = nil,
        penaltyRates: JSON? = nil
    ) async throws(Lithic.Failure) -> Lithic.TierScheduleEntry {
        try await self.contract.v1.financialAccounts.interestTierSchedule.create(
            financialAccountToken: self.financialAccountToken,
            LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.Create(
                effectiveDate: effectiveDate,
                creditProductToken: creditProductToken,
                tierName: tierName,
                tierRates: tierRates,
                penaltyRates: penaltyRates
            )
        )
    }
}
