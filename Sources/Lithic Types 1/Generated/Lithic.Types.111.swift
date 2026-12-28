public import JSON
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HoldAdjustmentAction: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.HoldAdjustmentAction.TypeValue
        public var mode: Lithic.HoldAdjustmentAction.Mode
        public var value: Int64

        public init(mode: Lithic.HoldAdjustmentAction.Mode, value: Int64) {
            self.mode = mode
            self.value = value
            self.type = .holdAdjustment
        }

        private init(type: Lithic.HoldAdjustmentAction.TypeValue, mode: Lithic.HoldAdjustmentAction.Mode, value: Int64) {
            self.type = type
            self.mode = mode
            self.value = value
        }
    }
}

extension Lithic.HoldAdjustmentAction.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.HoldAdjustmentAction.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REPLACE_WITH_AMOUNT": .replaceWithAmount
            case "ADD_PERCENTAGE": .addPercentage
            case "ADD_AMOUNT": .addAmount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replaceWithAmount: "REPLACE_WITH_AMOUNT"
        case .addPercentage: "ADD_PERCENTAGE"
        case .addAmount: "ADD_AMOUNT"
        case .other(let value): value
        }
    }
}

extension Lithic.HoldAdjustmentAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case holdAdjustment = "HOLD_ADJUSTMENT"
    }
}

extension Lithic.HoldAdjustmentAction {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replaceWithAmount
        case addPercentage
        case addAmount
        case other(String)
    }
}
