import Elementary

func renderSamples() -> [String] {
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
    var lang = "en"
    var head: some HTML { meta(.charset(.utf8)) }
    var body: some HTML { Card(title: "Hello & welcome") }
}

struct Card: HTML {
    let title: String

    var body: some HTML {
        HTMLComment("card")
        if title.isEmpty {
            p { "untitled" }
        } else {
            h2 { title }
        }
        Group {
            ul {
                for item in ["a", "b"] {
                    li { item }
                }
            }
            ol {
                ForEach(["c", "d"]) { item in li { item } }
            }
        }
    }
}
