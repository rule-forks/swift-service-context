import InstrumentationBaggage
import Testing

@Suite
struct `CompatibilityShims Tests` {
    @available(*, deprecated, message: "It tests the deprecated names.")
    enum Request: BaggageKey {
        typealias Value = String
        static let nameOverride: String? = "request"
    }

    @available(*, deprecated, message: "It tests the deprecated names.")
    @Test
    func `the old names are the types of ServiceContext`() {
        #expect(Baggage.self == ServiceContext.self)
        #expect(AnyBaggageKey.self == AnyServiceContextKey.self)
    }

    @available(*, deprecated, message: "It tests the deprecated names.")
    @Test
    func `a value set through the old names is read as the current ServiceContext`() {
        var baggage = Baggage.topLevel
        baggage[Request.self] = "7"
        Baggage.withValue(baggage) {
            #expect(ServiceContext.current?[Request.self] == "7")
        }
        #expect(ServiceContext.current == nil)
    }

    @available(*, deprecated, message: "It tests the deprecated names.")
    @Test
    func `a walk gives each key with its name`() {
        var baggage = Baggage.topLevel
        baggage[Request.self] = "7"
        var names: [String] = []
        baggage.forEach { key, _ in names.append(key.name) }
        #expect(names == ["request"])
    }
}
