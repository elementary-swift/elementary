import Elementary

public func renderSamples() -> [String] {
    [
        Page().render(),
        Card(title: "").render(),
        div { "first\nsecond" }.renderFormatted(),
        SVG.svg(.viewBox(0, 0, 10, 10)) {
            SVG.g(.id("layer")) { SVG.circle(.cx(5), .cy(5), .r(4)) }
        }.render(),
    ]
}

struct Page: HTMLDocument {
    var title = "Embedded"
    var head: some HTML { meta(.charset(.utf8)) }
    var body: some HTML { Card(title: "Hello & welcome") }
}

struct Card: HTML {
    let title: String

    var body: some HTML {
        if !title.isEmpty {
            h2 { title }
        }
        ul {
            ForEach(["a", "b"]) { item in li { item } }
        }
    }
}
