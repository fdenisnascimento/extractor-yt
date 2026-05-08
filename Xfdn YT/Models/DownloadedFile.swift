import Foundation

struct DownloadedFile: Identifiable {

    let id = UUID()

    let url: URL
    let name: String
    let size: String
    let createdAt: Date
    let isVideo: Bool
    
    var isAudio: Bool {
        !isVideo
    }
}
