public import JSON
public import JSON_Macros
public import Lithic_Types_1

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pos: Hashable, Sendable, JSON.Coded {
        public var entryMode: Lithic.PosEntryMode
        public var terminal: Lithic.PosTerminal

        public init(entryMode: Lithic.PosEntryMode, terminal: Lithic.PosTerminal) {
            self.entryMode = entryMode
            self.terminal = terminal
        }
    }
}
