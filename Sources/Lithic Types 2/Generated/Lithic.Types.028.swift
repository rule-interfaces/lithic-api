public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialAccountCreditConfigResponse: Hashable, Sendable, JSON.Coded {
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var autoCollectionConfiguration: Lithic.AutoCollectionConfigurationResponse
        public var creditLimit: Int64?
        public var externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var creditProductToken: String?
        public var tier: String?

        public init(
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            autoCollectionConfiguration: Lithic.AutoCollectionConfigurationResponse,
            creditLimit: Int64? = nil,
            externalBankAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            creditProductToken: String? = nil,
            tier: String? = nil
        ) {
            self.accountToken = accountToken
            self.autoCollectionConfiguration = autoCollectionConfiguration
            self.creditLimit = creditLimit
            self.externalBankAccountToken = externalBankAccountToken
            self.creditProductToken = creditProductToken
            self.tier = tier
        }
    }
}
