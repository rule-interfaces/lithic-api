public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1
public import Lithic_Types_2

extension LithicContracts2.V1.FinancialAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreditConfiguration: CreditConfiguration.Interface, Sendable {
        public protocol Interface {
            func get(financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.FinancialAccountCreditConfigResponse
            func update(
                financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Request.Update
            ) async throws(Lithic.Failure) -> Lithic.FinancialAccountCreditConfigResponse
        }
    }
}

extension LithicContracts2.V1.FinancialAccounts.CreditConfiguration: HTTP.Interface {}

extension LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "credit_configuration"
    }
}

extension LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/financial_accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "credit_configuration"
        HTTP.Body.json(LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Request.Update.self)
    }
}

extension LithicContracts2.V1.FinancialAccounts.CreditConfiguration {
    public enum Request {}
}

extension LithicContracts2.V1.FinancialAccounts.CreditConfiguration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var creditLimit: Int64?
        public var externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var creditProductToken: String?
        public var tier: String?
        public var autoCollectionConfiguration: Lithic.AutoCollectionConfigurationRequest?

        public init(
            creditLimit: Int64? = nil,
            externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            creditProductToken: String? = nil,
            tier: String? = nil,
            autoCollectionConfiguration: Lithic.AutoCollectionConfigurationRequest? = nil
        ) {
            self.creditLimit = creditLimit
            self.externalBankAccountToken = externalBankAccountToken
            self.creditProductToken = creditProductToken
            self.tier = tier
            self.autoCollectionConfiguration = autoCollectionConfiguration
        }
    }
}
