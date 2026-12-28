extension Lithic {
    @frozen public struct Key: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Lithic.Key {
    package var secret: String { self.rawValue }
}

extension Lithic.Key: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Lithic.Key: CustomStringConvertible, CustomReflectable {
    public var description: String { "hidden" }

    public var customMirror: Mirror { Mirror(self, children: []) }
}
