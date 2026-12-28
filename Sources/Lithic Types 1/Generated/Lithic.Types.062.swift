public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoanTapeRebuildConfiguration: Hashable, Sendable, JSON.Coded {
        public var rebuildNeeded: Bool
        public var rebuildFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var lastRebuild: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(rebuildNeeded: Bool, rebuildFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, lastRebuild: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.rebuildNeeded = rebuildNeeded
            self.rebuildFrom = rebuildFrom
            self.lastRebuild = lastRebuild
        }
    }
}
