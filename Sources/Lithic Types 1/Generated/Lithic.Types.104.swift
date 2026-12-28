public import JSON
public import JSON_Macros

extension Lithic {
    public enum VelocityLimitPeriod: Hashable, Sendable, JSON.Coded {
        indirect case trailingWindowObject(Lithic.VelocityLimitPeriod.TrailingWindowObject)
        indirect case fixedWindowDay(Lithic.VelocityLimitPeriod.FixedWindowDay)
        indirect case fixedWindowWeek(Lithic.VelocityLimitPeriod.FixedWindowWeek)
        indirect case fixedWindowMonth(Lithic.VelocityLimitPeriod.FixedWindowMonth)
        indirect case fixedWindowYear(Lithic.VelocityLimitPeriod.FixedWindowYear)
        case other(JSON)
    }
}

extension Lithic.VelocityLimitPeriod.TrailingWindowObject.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.VelocityLimitPeriod.TrailingWindowObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom = "CUSTOM"
    }
}

extension Lithic.VelocityLimitPeriod.FixedWindowDay.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.VelocityLimitPeriod.FixedWindowDay {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day = "DAY"
    }
}

extension Lithic.VelocityLimitPeriod.FixedWindowWeek.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.VelocityLimitPeriod.FixedWindowWeek {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case week = "WEEK"
    }
}

extension Lithic.VelocityLimitPeriod.FixedWindowMonth.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.VelocityLimitPeriod.FixedWindowMonth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month = "MONTH"
    }
}

extension Lithic.VelocityLimitPeriod.FixedWindowYear.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.VelocityLimitPeriod.FixedWindowYear {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case year = "YEAR"
    }
}

extension Lithic.VelocityLimitPeriod {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("CUSTOM") { return .trailingWindowObject(try Lithic.VelocityLimitPeriod.TrailingWindowObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DAY") { return .fixedWindowDay(try Lithic.VelocityLimitPeriod.FixedWindowDay.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("WEEK") { return .fixedWindowWeek(try Lithic.VelocityLimitPeriod.FixedWindowWeek.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MONTH") { return .fixedWindowMonth(try Lithic.VelocityLimitPeriod.FixedWindowMonth.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("YEAR") { return .fixedWindowYear(try Lithic.VelocityLimitPeriod.FixedWindowYear.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .trailingWindowObject(let value): try Lithic.VelocityLimitPeriod.TrailingWindowObject.coder.json(value)
                case .fixedWindowDay(let value): try Lithic.VelocityLimitPeriod.FixedWindowDay.coder.json(value)
                case .fixedWindowWeek(let value): try Lithic.VelocityLimitPeriod.FixedWindowWeek.coder.json(value)
                case .fixedWindowMonth(let value): try Lithic.VelocityLimitPeriod.FixedWindowMonth.coder.json(value)
                case .fixedWindowYear(let value): try Lithic.VelocityLimitPeriod.FixedWindowYear.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.VelocityLimitPeriod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrailingWindowObject: Hashable, Sendable, JSON.Coded {
        public var duration: Int64
        public let type: Lithic.VelocityLimitPeriod.TrailingWindowObject.TypeValue

        public init(duration: Int64) {
            self.duration = duration
            self.type = .custom
        }

        private init(duration: Int64, type: Lithic.VelocityLimitPeriod.TrailingWindowObject.TypeValue) {
            self.duration = duration
            self.type = type
        }
    }
}

extension Lithic.VelocityLimitPeriod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FixedWindowDay: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.VelocityLimitPeriod.FixedWindowDay.TypeValue

        public init() {
            self.type = .day
        }

        private init(type: Lithic.VelocityLimitPeriod.FixedWindowDay.TypeValue) {
            self.type = type
        }
    }
}

extension Lithic.VelocityLimitPeriod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FixedWindowWeek: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.VelocityLimitPeriod.FixedWindowWeek.TypeValue
        public var dayOfWeek: Int64?

        public init(dayOfWeek: Int64? = nil) {
            self.dayOfWeek = dayOfWeek
            self.type = .week
        }

        private init(type: Lithic.VelocityLimitPeriod.FixedWindowWeek.TypeValue, dayOfWeek: Int64?) {
            self.type = type
            self.dayOfWeek = dayOfWeek
        }
    }
}

extension Lithic.VelocityLimitPeriod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FixedWindowMonth: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.VelocityLimitPeriod.FixedWindowMonth.TypeValue
        public var dayOfMonth: Int64?

        public init(dayOfMonth: Int64? = nil) {
            self.dayOfMonth = dayOfMonth
            self.type = .month
        }

        private init(type: Lithic.VelocityLimitPeriod.FixedWindowMonth.TypeValue, dayOfMonth: Int64?) {
            self.type = type
            self.dayOfMonth = dayOfMonth
        }
    }
}

extension Lithic.VelocityLimitPeriod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FixedWindowYear: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.VelocityLimitPeriod.FixedWindowYear.TypeValue
        public var dayOfMonth: Int64?
        public var month: Int64?

        public init(dayOfMonth: Int64? = nil, month: Int64? = nil) {
            self.dayOfMonth = dayOfMonth
            self.month = month
            self.type = .year
        }

        private init(type: Lithic.VelocityLimitPeriod.FixedWindowYear.TypeValue, dayOfMonth: Int64?, month: Int64?) {
            self.type = type
            self.dayOfMonth = dayOfMonth
            self.month = month
        }
    }
}
