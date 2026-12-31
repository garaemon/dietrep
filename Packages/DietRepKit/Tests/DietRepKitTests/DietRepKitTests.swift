import Testing

@testable import DietRepKit

struct DietRepKitTests {
    @Test func versionMatchesMarketingVersion() {
        #expect(DietRepKit.version == "0.1.0")
    }
}
