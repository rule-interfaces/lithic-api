public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Lithic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalCardArt: Hashable, Sendable, JSON.Coded {
        public var cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var isEnabled: Bool
        public var network: Lithic.DigitalCardArt.Network
        public var token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isCardProgramDefault: Bool?

        public init(
            cardProgramToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            isEnabled: Bool,
            network: Lithic.DigitalCardArt.Network,
            token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isCardProgramDefault: Bool? = nil
        ) {
            self.cardProgramToken = cardProgramToken
            self.created = created
            self.description = description
            self.isEnabled = isEnabled
            self.network = network
            self.token = token
            self.isCardProgramDefault = isCardProgramDefault
        }
    }
}

extension Lithic.DigitalCardArt.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MASTERCARD": .mastercard
            case "VISA": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mastercard: "MASTERCARD"
        case .visa: "VISA"
        case .other(let value): value
        }
    }
}

extension Lithic.DigitalCardArt {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mastercard
        case visa
        case other(String)
    }
}
