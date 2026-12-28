public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferLimitItem: Hashable, Sendable, JSON.Coded {
        public var companyId: String
        public var financialEntityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isFbo: Bool
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var programLimitPerTransaction: Lithic.DirectionalLimits
        public var dailyLimit: Lithic.DirectionalLimits
        public var monthlyLimit: Lithic.DirectionalLimits

        public init(
            companyId: String,
            financialEntityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isFbo: Bool,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            programLimitPerTransaction: Lithic.DirectionalLimits,
            dailyLimit: Lithic.DirectionalLimits,
            monthlyLimit: Lithic.DirectionalLimits
        ) {
            self.companyId = companyId
            self.financialEntityId = financialEntityId
            self.isFbo = isFbo
            self.date = date
            self.programLimitPerTransaction = programLimitPerTransaction
            self.dailyLimit = dailyLimit
            self.monthlyLimit = monthlyLimit
        }
    }
}
