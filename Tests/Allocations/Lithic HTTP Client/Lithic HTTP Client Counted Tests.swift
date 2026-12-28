#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Lithic
    import Lithic_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Lithic client at key over`() {
            let value1: Swift.String = "a"
            let value2: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: value1)
            let value3: Lithic.Key = Lithic.Key(rawValue: value1)
            let value4: IETF.RFC.`9110`.Message.Response<[Byte]> = IETF.RFC.`9110`.Message.Response<[Byte]>.blank
            let value5: IETF.RFC.`9110`.Message.Response<HTTP.Client.Body> = IETF.RFC.`9110`.Message.Response<HTTP.Client.Body>.blank
            let value6: HTTP.Client.Streaming = HTTP.Client.Streaming(send: { _ in value5 }, upload: { _ in value5 })
            let value7: HTTP.Client = HTTP.Client(send: { _ in value4 }, streaming: value6)
            Self.record("Lithic.client(at:key:over:)", expected: 9) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Lithic.client(at: value2, key: value3, over: value7))
                } catch {}
            }
        }

        @Test
        func `Lithic origin`() {
            Self.record("Lithic.origin()", expected: 1) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Lithic.origin())
                } catch {}
            }
        }

        @Test
        func `Lithic sandbox`() {
            Self.record("Lithic.sandbox()", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Lithic.sandbox())
                } catch {}
            }
        }
    }
#endif
