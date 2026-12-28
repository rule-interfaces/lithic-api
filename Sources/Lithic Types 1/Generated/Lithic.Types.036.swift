public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queue: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var allowedResolutions: [String]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var caseCounts: Lithic.Queue.CaseCounts
        public var description: String?

        public init(
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            allowedResolutions: [String],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            caseCounts: Lithic.Queue.CaseCounts,
            description: String? = nil
        ) {
            self.token = token
            self.name = name
            self.allowedResolutions = allowedResolutions
            self.created = created
            self.updated = updated
            self.caseCounts = caseCounts
            self.description = description
        }
    }
}

extension Lithic.Queue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCounts: Hashable, Sendable, JSON.Coded {
        @Named("OPEN")
        public var open: Int64?
        @Named("ASSIGNED")
        public var assigned: Int64?
        @Named("IN_REVIEW")
        public var inReview: Int64?
        @Named("ESCALATED")
        public var escalated: Int64?
        @Named("RESOLVED")
        public var resolved: Int64?
        @Named("CLOSED")
        public var closed: Int64?

        public init(open: Int64? = nil, assigned: Int64? = nil, inReview: Int64? = nil, escalated: Int64? = nil, resolved: Int64? = nil, closed: Int64? = nil) {
            self.open = open
            self.assigned = assigned
            self.inReview = inReview
            self.escalated = escalated
            self.resolved = resolved
            self.closed = closed
        }
    }
}
