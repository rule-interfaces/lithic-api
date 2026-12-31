import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Lithic
import Lithic_Test_Support
import Testing

@Suite struct `Lithic.API Tests` {}

extension `Lithic.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Lithic.Path {
        Lithic.Path(
            Lithic.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static let card = #"""
        {"account_token":"f3f4918c-dee9-464d-a819-4aa42901d624","card_program_token":"5e9483eb-8103-4e16-9794-2106111b2eca","created":"2021-06-28T22:53:15Z","cvv":"776","exp_month":"06","exp_year":"2027","last_four":"4142","memo":"New Card","pan":"4111111289144142","pin_status":"OK","spend_limit":1000,"spend_limit_duration":"TRANSACTION","state":"OPEN","tags":{"risk-level":"high"},"token":"7ef7d65c-9023-4da3-b113-3b8583fd7951","type":"VIRTUAL"}
        """#

    @Test
    func `the example of a new card is sent and read back`() throws {
        let example = #"{"memo":"New Card","spend_limit":1000,"spend_limit_duration":"TRANSACTION","state":"OPEN","tags":{"risk-level":"high"},"type":"VIRTUAL"}"#
        let request = try Lithic.API.V1.Cards.Request.Create.coder.parse(json: Self.json(example))
        let call = Lithic.API.Call.v1(.cards(.create(.init(.init(), request))))
        let sent = try Lithic.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/v1/cards")
        #expect(try Self.members(Self.json(Self.text(sent.content))) == Self.members(Self.json(example)))
        #expect(try Lithic.API.Laws.reads(call))
    }

    @Test
    func `the example of a card with its number is read`() async throws {
        let card = try await Self.answering(.ok, Self.card).v1.cards.searchByPan.create(pan: "4111111289144142")

        #expect(card.lastFour == "4142")
        #expect(card.pan == "4111111289144142")
        #expect(card.cvv == "776")
        #expect(card.spendLimit == 1000)
        #expect(card.tags == ["risk-level": "high"])
    }

    @Test
    func `a card number stands in no description or dump of a request or a reply`() async throws {
        let request = Lithic.API.V1.Cards.SearchByPan.Request.Create(pan: "4111111289144142")
        let call = Lithic.API.Call.v1(.cards(.searchByPan(.create(.init(request)))))
        let card = try await Self.answering(.ok, Self.card).v1.cards.searchByPan.create(pan: "4111111289144142")
        var dumped = ""
        dump(request, to: &dumped)
        dump(call, to: &dumped)
        dump(card, to: &dumped)
        let shown = "\(request) \(call) \(card) \(Swift::String(reflecting: card)) \(dumped)"

        #expect(!shown.contains("4111111289144142"))
        #expect(!shown.contains("776"))
        #expect(shown.contains("hidden"))
    }

    @Test
    func `the key stands in no description`() {
        let key = Lithic.Key(rawValue: "the-key")
        var dumped = ""
        dump(key, to: &dumped)

        #expect(!"\(key) \(dumped)".contains("the-key"))
    }

    @Test
    func `a card number that Lithic quotes stands in no error`() async {
        let lithic = Self.answering(
            .badRequest,
            #"{"message":"No card 4111111289144142, nor 4111-1111-2891-4414 2","debugging_request_id":"9a48ed6b-2a1c-4a3f-a5a5-1f2e8b5b9d3c"}"#
        )
        let failure = await #expect(throws: Lithic.Failure.self) {
            _ = try await lithic.v1.cards.searchByPan.create(pan: "4111111289144142")
        }

        #expect(
            failure
                == .refused(.badRequest, reason: "No card hidden, nor hidden", debuggingRequestId: "9a48ed6b-2a1c-4a3f-a5a5-1f2e8b5b9d3c")
        )
    }

    @Test(
        arguments: [
            (#"{"message":"Card not found","debugging_request_id":"id-1"}"#, "Card not found", "id-1"),
            (#"{"error":"Invalid input"}"#, "Invalid input", nil),
            (#"{"message":"Transfer 123456789012 on 2026-12-28 failed"}"#, "Transfer 123456789012 on 2026-12-28 failed", nil),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Lithic's words and request id`(body: Swift.String, reason: Swift.String?, id: Swift.String?) async {
        let lithic = Self.answering(.notFound, body)

        await #expect(throws: Lithic.Failure.refused(.notFound, reason: reason, debuggingRequestId: id)) {
            _ = try await lithic.v1.status.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Lithic.Failure.refused(.badRequest, reason: "no card", debuggingRequestId: "id-1")
        var response = HTTP.Router.Response(status: .ok)
        try Lithic.Failure.refusal.serialize(failure, into: &response)

        #expect(try Lithic.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a call that does not reach Lithic fails as unreachable`() async {
        struct Offline: Swift.Error {}
        let lithic = Lithic.Path(Lithic.API(sending: { _ in throw Offline() }))

        await #expect(throws: Lithic.Failure.unreachable) {
            _ = try await lithic.v1.status.get()
        }
    }

    @Test
    func `a reply that is not the status asked for fails as unreadable`() async {
        let lithic = Self.answering(.ok, "not JSON")

        await #expect(throws: Lithic.Failure.unreadable) {
            _ = try await lithic.v1.status.get()
        }
    }
}
