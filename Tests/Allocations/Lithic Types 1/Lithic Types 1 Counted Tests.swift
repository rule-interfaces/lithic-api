#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import Byte
    import JSON
    import Lithic
    import Lithic_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Lithic Alternatives parse`() {
            let alternatives = Lithic.Alternatives<Swift.Bool>(read: { _ throws(JSON.Error) in true }, write: { _ throws(JSON.Error) in JSON.null })
            let sample = "{}".utf8.map(Byte.init(bitPattern:))
            Self.record("Lithic.Alternatives.parse(_:)", expected: 0) {
                let bytes = sample
                let span = bytes.span
                var events = JSON.Span.Stream(span)
                do throws(JSON.Error) {
                    Benchmark.consume(try alternatives.parse(&events))
                } catch {}
            }
        }

        @Test
        func `Lithic PaymentCredentials customMirror`() {
            let value12: Swift::String = "a"
            let value19: Coder::Coder.Text<IETF.RFC.`3339`.DateTime> = Coder::Coder.Text<IETF.RFC.`3339`.DateTime>(text: value12)
            let value132: Lithic.PaymentCredentials = Lithic.PaymentCredentials(value: value12, expirationMonth: value12, expirationYear: value12, cvv: value12, expiresAt: value19)
            Self.record("Lithic.PaymentCredentials.customMirror", expected: 5) { Benchmark.consume(value132.customMirror) }
        }

        @Test
        func `Lithic BulkOrderResponse init token status shippingAddress shippingMethod cardTokens created updated customerProductId`() {
            let value12: Swift::String = "a"
            let value13: Coder::Coder.Text<IETF.RFC.`9562`.UUID> = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: value12)
            let value31: Lithic.BulkOrderResponse.Status = Lithic.BulkOrderResponse.Status.open
            let value7: JSON = JSON.null
            let value32: Lithic.BulkOrderResponse.ShippingMethod = Lithic.BulkOrderResponse.ShippingMethod.bulkExpedited
            let value19: Coder::Coder.Text<IETF.RFC.`3339`.DateTime> = Coder::Coder.Text<IETF.RFC.`3339`.DateTime>(text: value12)
            Self.record("Lithic.BulkOrderResponse.init(token:status:shippingAddress:shippingMethod:cardTokens:created:updated:customerProductId:)", expected: 0) {
                Benchmark.consume(Lithic.BulkOrderResponse(token: value13, status: value31, shippingAddress: value7, shippingMethod: value32, cardTokens: [], created: value19, updated: value19))
            }
        }
    }
#endif
