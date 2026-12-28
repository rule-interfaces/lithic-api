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
    public struct WorkflowEvent: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Lithic.WorkflowEvent.TypeValue
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: Lithic.WorkflowEventData

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: Lithic.WorkflowEventData) {
            self.token = token
            self.created = created
            self.data = data
            self.type = .workflow
        }

        private init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Lithic.WorkflowEvent.TypeValue, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: Lithic.WorkflowEventData) {
            self.token = token
            self.type = type
            self.created = created
            self.data = data
        }
    }
}

extension Lithic.WorkflowEvent.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.WorkflowEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflow = "WORKFLOW"
    }
}
