import Testing

@testable import DietRepKit

struct DietRepKitTests {
    @Test func versionLabelIncludesAppName() {
        #expect(DietRepKit.makeVersionLabel() == "DietRep 0.1.0")
    }
}
