public import JSON
public import JSON_Macros

extension Lithic {
    public enum AchAction: Hashable, Sendable, JSON.Coded {
        indirect case approveActionAch(Lithic.AchAction.ApproveActionAch)
        indirect case returnAction(Lithic.AchAction.ReturnAction)
        case other(JSON)
    }
}

extension Lithic.AchAction.ApproveActionAch.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.AchAction.ApproveActionAch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case approve = "APPROVE"
    }
}

extension Lithic.AchAction.ReturnAction.TypeValue {
    public var description: String { rawValue }
}

extension Lithic.AchAction.ReturnAction.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "R01": .r01
            case "R02": .r02
            case "R03": .r03
            case "R04": .r04
            case "R05": .r05
            case "R06": .r06
            case "R07": .r07
            case "R08": .r08
            case "R09": .r09
            case "R10": .r10
            case "R11": .r11
            case "R12": .r12
            case "R13": .r13
            case "R14": .r14
            case "R15": .r15
            case "R16": .r16
            case "R17": .r17
            case "R18": .r18
            case "R19": .r19
            case "R20": .r20
            case "R21": .r21
            case "R22": .r22
            case "R23": .r23
            case "R24": .r24
            case "R25": .r25
            case "R26": .r26
            case "R27": .r27
            case "R28": .r28
            case "R29": .r29
            case "R30": .r30
            case "R31": .r31
            case "R32": .r32
            case "R33": .r33
            case "R34": .r34
            case "R35": .r35
            case "R36": .r36
            case "R37": .r37
            case "R38": .r38
            case "R39": .r39
            case "R40": .r40
            case "R41": .r41
            case "R42": .r42
            case "R43": .r43
            case "R44": .r44
            case "R45": .r45
            case "R46": .r46
            case "R47": .r47
            case "R50": .r50
            case "R51": .r51
            case "R52": .r52
            case "R53": .r53
            case "R61": .r61
            case "R62": .r62
            case "R67": .r67
            case "R68": .r68
            case "R69": .r69
            case "R70": .r70
            case "R71": .r71
            case "R72": .r72
            case "R73": .r73
            case "R74": .r74
            case "R75": .r75
            case "R76": .r76
            case "R77": .r77
            case "R80": .r80
            case "R81": .r81
            case "R82": .r82
            case "R83": .r83
            case "R84": .r84
            case "R85": .r85
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .r01: "R01"
        case .r02: "R02"
        case .r03: "R03"
        case .r04: "R04"
        case .r05: "R05"
        case .r06: "R06"
        case .r07: "R07"
        case .r08: "R08"
        case .r09: "R09"
        case .r10: "R10"
        case .r11: "R11"
        case .r12: "R12"
        case .r13: "R13"
        case .r14: "R14"
        case .r15: "R15"
        case .r16: "R16"
        case .r17: "R17"
        case .r18: "R18"
        case .r19: "R19"
        case .r20: "R20"
        case .r21: "R21"
        case .r22: "R22"
        case .r23: "R23"
        case .r24: "R24"
        case .r25: "R25"
        case .r26: "R26"
        case .r27: "R27"
        case .r28: "R28"
        case .r29: "R29"
        case .r30: "R30"
        case .r31: "R31"
        case .r32: "R32"
        case .r33: "R33"
        case .r34: "R34"
        case .r35: "R35"
        case .r36: "R36"
        case .r37: "R37"
        case .r38: "R38"
        case .r39: "R39"
        case .r40: "R40"
        case .r41: "R41"
        case .r42: "R42"
        case .r43: "R43"
        case .r44: "R44"
        case .r45: "R45"
        case .r46: "R46"
        case .r47: "R47"
        case .r50: "R50"
        case .r51: "R51"
        case .r52: "R52"
        case .r53: "R53"
        case .r61: "R61"
        case .r62: "R62"
        case .r67: "R67"
        case .r68: "R68"
        case .r69: "R69"
        case .r70: "R70"
        case .r71: "R71"
        case .r72: "R72"
        case .r73: "R73"
        case .r74: "R74"
        case .r75: "R75"
        case .r76: "R76"
        case .r77: "R77"
        case .r80: "R80"
        case .r81: "R81"
        case .r82: "R82"
        case .r83: "R83"
        case .r84: "R84"
        case .r85: "R85"
        case .other(let value): value
        }
    }
}

extension Lithic.AchAction.ReturnAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `return` = "RETURN"
    }
}

extension Lithic.AchAction.ReturnAction {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r01
        case r02
        case r03
        case r04
        case r05
        case r06
        case r07
        case r08
        case r09
        case r10
        case r11
        case r12
        case r13
        case r14
        case r15
        case r16
        case r17
        case r18
        case r19
        case r20
        case r21
        case r22
        case r23
        case r24
        case r25
        case r26
        case r27
        case r28
        case r29
        case r30
        case r31
        case r32
        case r33
        case r34
        case r35
        case r36
        case r37
        case r38
        case r39
        case r40
        case r41
        case r42
        case r43
        case r44
        case r45
        case r46
        case r47
        case r50
        case r51
        case r52
        case r53
        case r61
        case r62
        case r67
        case r68
        case r69
        case r70
        case r71
        case r72
        case r73
        case r74
        case r75
        case r76
        case r77
        case r80
        case r81
        case r82
        case r83
        case r84
        case r85
        case other(String)
    }
}

extension Lithic.AchAction {
    public static var coder: Lithic.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("RETURN") { return .returnAction(try Lithic.AchAction.ReturnAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("APPROVE") { return .approveActionAch(try Lithic.AchAction.ApproveActionAch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .approveActionAch(let value): try Lithic.AchAction.ApproveActionAch.coder.json(value)
                case .returnAction(let value): try Lithic.AchAction.ReturnAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Lithic.AchAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApproveActionAch: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.AchAction.ApproveActionAch.TypeValue

        public init() {
            self.type = .approve
        }

        private init(type: Lithic.AchAction.ApproveActionAch.TypeValue) {
            self.type = type
        }
    }
}

extension Lithic.AchAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnAction: Hashable, Sendable, JSON.Coded {
        public let type: Lithic.AchAction.ReturnAction.TypeValue
        public var code: Lithic.AchAction.ReturnAction.Code

        public init(code: Lithic.AchAction.ReturnAction.Code) {
            self.code = code
            self.type = .`return`
        }

        private init(type: Lithic.AchAction.ReturnAction.TypeValue, code: Lithic.AchAction.ReturnAction.Code) {
            self.type = type
            self.code = code
        }
    }
}
