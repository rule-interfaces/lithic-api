public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import Lithic_Contracts_2
public import Lithic_Types
public import Lithic_Types_1

extension Lithic.Path.V1.FinancialAccount {
    public struct InterestTierScheduleStep: Sendable {
        package let contract: LithicContracts.API
        package let financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    }
}

extension Lithic.Path.V1.FinancialAccount {
    public func interestTierSchedule(_ effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) -> Lithic.Path.V1.FinancialAccount.InterestTierScheduleStep {
        .init(contract: contract, financialAccountToken: financialAccountToken, effectiveDate: effectiveDate)
    }
}

extension Lithic.Path.V1.FinancialAccount.InterestTierScheduleStep {
    public func get() async throws(Lithic.Failure) -> Lithic.TierScheduleEntry {
        try await self.contract.v1.financialAccounts.interestTierSchedule.get(financialAccountToken: self.financialAccountToken, effectiveDate: self.effectiveDate)
    }

    public func replace(tierName: String? = nil, tierRates: JSON? = nil, penaltyRates: JSON? = nil) async throws(Lithic.Failure) -> Lithic.TierScheduleEntry {
        try await self.contract.v1.financialAccounts.interestTierSchedule.replace(
            financialAccountToken: self.financialAccountToken,
            effectiveDate: self.effectiveDate,
            LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.Replace(tierName: tierName, tierRates: tierRates, penaltyRates: penaltyRates)
        )
    }

    public func delete() async throws(Lithic.Failure) {
        try await self.contract.v1.financialAccounts.interestTierSchedule.delete(financialAccountToken: self.financialAccountToken, effectiveDate: self.effectiveDate)
    }
}
