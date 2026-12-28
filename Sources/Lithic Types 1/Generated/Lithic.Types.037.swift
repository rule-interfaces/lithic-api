public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkProgram: Hashable, Sendable, JSON.Coded {
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var registeredProgramIdentificationNumber: String
        public var name: String
        public var defaultProductCode: String

        public init(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, registeredProgramIdentificationNumber: String, name: String, defaultProductCode: String) {
            self.token = token
            self.registeredProgramIdentificationNumber = registeredProgramIdentificationNumber
            self.name = name
            self.defaultProductCode = defaultProductCode
        }
    }
}
