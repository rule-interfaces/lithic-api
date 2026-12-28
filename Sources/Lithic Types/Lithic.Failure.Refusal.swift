import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Lithic.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Lithic.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Lithic.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Lithic.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Lithic.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Lithic.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(
            input.status,
            reason: explanation?.reason.map(Lithic.Failure.redacting),
            debuggingRequestId: explanation?.debuggingRequestId
        )
    }

    public func serialize(_ output: Lithic.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason, let debuggingRequestId) = output else { throw .unprintable }
        buffer.status = status
        guard reason != nil || debuggingRequestId != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Lithic.Failure.Explanation.coder.serialize(
                .init(message: reason, debuggingRequestId: debuggingRequestId),
                into: &text
            )
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Lithic.Failure.Refusal: Swift.Equatable {}
extension Lithic.Failure.Refusal: Swift.Hashable {}
