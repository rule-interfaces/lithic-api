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
    public struct LoanTapeConfiguration: Hashable, Sendable, JSON.Coded {
        public var instanceToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var creditProductToken: String?
        public var loanTapeRebuildConfiguration: Lithic.LoanTapeRebuildConfiguration?
        public var tierScheduleChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            instanceToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            financialAccountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creditProductToken: String? = nil,
            loanTapeRebuildConfiguration: Lithic.LoanTapeRebuildConfiguration? = nil,
            tierScheduleChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.instanceToken = instanceToken
            self.financialAccountToken = financialAccountToken
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.creditProductToken = creditProductToken
            self.loanTapeRebuildConfiguration = loanTapeRebuildConfiguration
            self.tierScheduleChangedAt = tierScheduleChangedAt
        }
    }
}
