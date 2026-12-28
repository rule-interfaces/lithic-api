import Lithic
import Lithic_Test_Support
import Testing

@Suite struct `Lithic.API.Laws Tests` {}

extension `Lithic.API.Laws Tests` {
    @Test
    func `a call named through the public import reads back`() throws {
        let call: Lithic.API.Call = .v1(.status(.get(.init())))

        #expect(try Lithic.API.Laws.reads(call))
    }
}
