import AVKit

class NoScrollAVPlayerView: AVPlayerView {

    override func scrollWheel(
        with event: NSEvent
    ) {

        // Ignora scroll no player
    }
}
