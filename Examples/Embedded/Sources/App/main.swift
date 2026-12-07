for sample in renderSamples() {
    print(sample)
}
for sample in try await renderAsyncSamples() {
    print(sample)
}
