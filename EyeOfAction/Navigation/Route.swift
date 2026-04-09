import Foundation

enum Route: Hashable {
    case sessionSetup
    case practice(config: SessionConfig)
    case sessionComplete(result: SessionResult)
}
