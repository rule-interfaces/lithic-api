public import IETF_RFC_9110

extension Lithic {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, reason: String?, debuggingRequestId: String?)
        case unreachable
        case unreadable
    }
}
