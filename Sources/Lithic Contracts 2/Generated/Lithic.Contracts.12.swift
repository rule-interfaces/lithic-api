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
public import Lithic_Types_2

extension LithicContracts2.V1.FinancialAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InterestTierSchedule: InterestTierSchedule.Interface, Sendable {
        public protocol Interface {
            func list(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.ListQuery
            ) async throws(Lithic.Failure) -> Lithic.TierScheduleResponse
            func create(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.Create
            ) async throws(Lithic.Failure) -> Lithic.TierScheduleEntry
            func get(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
            ) async throws(Lithic.Failure) -> Lithic.TierScheduleEntry
            func replace(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
                _ request: LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.Replace
            ) async throws(Lithic.Failure) -> Lithic.TierScheduleEntry
            func delete(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) async throws(Lithic.Failure)
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "interest_tier_schedule"
        HTTP.Query.form(LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.ListQuery.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "interest_tier_schedule"
        HTTP.Body.json(LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.Create.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "interest_tier_schedule"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "interest_tier_schedule"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.self)
        HTTP.Body.json(LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request.Replace.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "interest_tier_schedule"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var afterDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var beforeDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var forDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            afterDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            beforeDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            forDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.afterDate = afterDate
            self.beforeDate = beforeDate
            self.forDate = forDate
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var creditProductToken: String
        public var tierName: String?
        public var tierRates: JSON?
        public var penaltyRates: JSON?

        public init(effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, creditProductToken: String, tierName: String? = nil, tierRates: JSON? = nil, penaltyRates: JSON? = nil) {
            self.effectiveDate = effectiveDate
            self.creditProductToken = creditProductToken
            self.tierName = tierName
            self.tierRates = tierRates
            self.penaltyRates = penaltyRates
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.InterestTierSchedule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var tierName: String?
        public var tierRates: JSON?
        public var penaltyRates: JSON?

        public init(tierName: String? = nil, tierRates: JSON? = nil, penaltyRates: JSON? = nil) {
            self.tierName = tierName
            self.tierRates = tierRates
            self.penaltyRates = penaltyRates
        }
    }
}
