import Foundation

struct SessionConfig: Hashable {
    /// Seconds to display each pose
    let duration: Int
}

enum SessionDuration: Int, CaseIterable, Identifiable {
    case thirtySeconds = 30
    case oneMinute     = 60
    case twoMinutes    = 120
    case fiveMinutes   = 300

    var id: Int { rawValue }
    var seconds: Int { rawValue }

    var label: String {
        switch self {
        case .thirtySeconds: return "30s"
        case .oneMinute:     return "1 min"
        case .twoMinutes:    return "2 min"
        case .fiveMinutes:   return "5 min"
        }
    }
}
