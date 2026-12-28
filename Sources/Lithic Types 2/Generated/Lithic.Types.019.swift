public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnhancedData: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var common: Lithic.CommonData
        public var fleet: [Lithic.Fleet]

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            transactionToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            common: Lithic.CommonData,
            fleet: [Lithic.Fleet]
        ) {
            self.token = token
            self.transactionToken = transactionToken
            self.eventToken = eventToken
            self.common = common
            self.fleet = fleet
        }
    }
}
