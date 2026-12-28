public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredDocument: Hashable, Sendable, JSON.Coded {
        public var entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var validDocuments: [String]
        public var statusReasons: [String]

        public init(entityToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, validDocuments: [String], statusReasons: [String]) {
            self.entityToken = entityToken
            self.validDocuments = validDocuments
            self.statusReasons = statusReasons
        }
    }
}
