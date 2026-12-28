public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthRuleProgramEntity: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.AuthRuleProgramEntity.TypeValue

        public init() {
            self.type = .program
        }

        private init(type: Lithic.AuthRuleProgramEntity.TypeValue) {
            self.type = type
        }
    }
}

extension Lithic.AuthRuleProgramEntity.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.AuthRuleProgramEntity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case program = "PROGRAM"
    }
}
