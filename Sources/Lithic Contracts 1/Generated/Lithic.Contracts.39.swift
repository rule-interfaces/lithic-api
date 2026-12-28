public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lithic_Types
public import Lithic_Types_1

extension LithicContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BlockchainRecipients: BlockchainRecipients.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LithicContracts1.V1.BlockchainRecipients.Request.Create) async throws(Lithic.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Lithic.BlockchainRecipient>
            func get(blockchainRecipientToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Lithic.Failure) -> Lithic.BlockchainRecipient
        }
    }
}

extension LithicContracts1.V1.BlockchainRecipients: HTTP.Interface {}

extension LithicContracts1.V1.BlockchainRecipients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/blockchain_recipients"
        HTTP.Body.json(LithicContracts1.V1.BlockchainRecipients.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Lithic.BlockchainRecipient.Codec>>, Lithic.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Lithic.BlockchainRecipient.coder)), or: Lithic.Failure.refusal)
    }
}

extension LithicContracts1.V1.BlockchainRecipients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/blockchain_recipients"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LithicContracts1.V1.BlockchainRecipients {
    public enum Request {}
}

extension LithicContracts1.V1.BlockchainRecipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var chain: String
        public var address: String
        public var owner: String
        public var ownerType: LithicContracts1.V1.BlockchainRecipients.Request.Create.OwnerType
        public var accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var addressTag: String?
        public var name: String?

        public init(
            chain: String,
            address: String,
            owner: String,
            ownerType: LithicContracts1.V1.BlockchainRecipients.Request.Create.OwnerType,
            accountToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            addressTag: String? = nil,
            name: String? = nil
        ) {
            self.chain = chain
            self.address = address
            self.owner = owner
            self.ownerType = ownerType
            self.accountToken = accountToken
            self.addressTag = addressTag
            self.name = name
        }
    }
}

extension LithicContracts1.V1.BlockchainRecipients.Request.Create.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDIVIDUAL": .individual
            case "BUSINESS": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "INDIVIDUAL"
        case .business: "BUSINESS"
        case .other(let value): value
        }
    }
}

extension LithicContracts1.V1.BlockchainRecipients.Request.Create {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}
