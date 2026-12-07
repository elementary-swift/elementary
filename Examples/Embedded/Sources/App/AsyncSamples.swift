import Elementary

enum Values {
    @TaskLocal static var greeting = "hello"
    @TaskLocal static var name: String? = nil
}

func renderAsyncSamples() async throws -> [String] {
    [
        try await Feed().renderAsync(),
        try await div { Greeting() }.taskLocalValue(Values.$greeting, "hi").renderAsync(),
        try await div { Named() }.taskLocalValue(Values.$name, "Ada").renderAsync(),
    ]
}

struct Feed: HTML {
    var body: some HTML {
        AsyncContent {
            p { await headline() }
        }
        ul {
            AsyncForEach(Countdown(from: 2)) { n in li { "\(n)" } }
        }
    }
}

struct Greeting: HTML {
    @TaskLocalValue(Values.$greeting) var greeting
    var body: some HTML { span { greeting } }
}

struct Named: HTML {
    @TaskLocalValue(requiring: Values.$name) var name
    var body: some HTML { span { name } }
}

func headline() async -> String { "async" }

struct Countdown: AsyncSequence {
    typealias Element = Int
    let from: Int

    struct AsyncIterator: AsyncIteratorProtocol {
        var current: Int
        mutating func next() async -> Int? {
            guard current > 0 else { return nil }
            defer { current -= 1 }
            return current
        }
    }

    func makeAsyncIterator() -> AsyncIterator { AsyncIterator(current: from) }
}
