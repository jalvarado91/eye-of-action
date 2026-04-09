import Foundation

struct SessionResult: Hashable {
    let posesCompleted: Int
    let totalDuration: TimeInterval

    var formattedDuration: String {
        let total = Int(totalDuration)
        let minutes = total / 60
        let seconds = total % 60
        if minutes > 0 {
            return "\(minutes)m \(seconds)s"
        }
        return "\(seconds)s"
    }
}
