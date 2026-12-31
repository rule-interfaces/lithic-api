#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Lithic
    import Lithic_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Lithic Tests` {}

    extension `Lithic Tests` {
        @Test
        func `the production origin is Lithic's API host`() throws {
            #expect(try Lithic.origin() == IETF.RFC.`3986`.URI("https://api.lithic.com"))
        }

        @Test
        func `the client sends a whole request to Lithic, with the API key as it is`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: `Lithic.API Tests`.card.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Lithic.client(at: Lithic.sandbox(), key: "the-key", over: network)
            _ = try await Lithic.Path(Lithic.API(over: client)).v1.cards.searchByPan.create(pan: "4111111289144142")
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://sandbox.lithic.com/v1/cards/search_by_pan")
            #expect(request.headers[.authorization].map(\.text) == ["the-key"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"pan":"4111111289144142"}"#)
        }
    }
#endif
