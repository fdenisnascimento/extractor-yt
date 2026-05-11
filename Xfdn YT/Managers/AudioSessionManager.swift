import Foundation
import AVFoundation
import MediaPlayer

class AudioSessionManager {

    static let shared =
        AudioSessionManager()

    var currentPlayer: AVPlayer?

    func setupRemoteTransportControls() {

        let commandCenter =
            MPRemoteCommandCenter.shared()

        // MARK: - Play

        commandCenter.playCommand
            .addTarget { [weak self] _ in

                self?.currentPlayer?.play()

                return .success
            }

        // MARK: - Pause

        commandCenter.pauseCommand
            .addTarget { [weak self] _ in

                self?.currentPlayer?.pause()

                return .success
            }

        // MARK: - Toggle

        commandCenter.togglePlayPauseCommand
            .addTarget { [weak self] _ in

                guard let player =
                    self?.currentPlayer else {

                    return .commandFailed
                }

                if player.timeControlStatus
                    == .playing {

                    player.pause()

                } else {

                    player.play()
                }

                return .success
            }
    }

    // MARK: - Now Playing

    func setupNowPlaying(
        title: String
    ) {

        MPNowPlayingInfoCenter.default()
            .nowPlayingInfo = [

                MPMediaItemPropertyTitle:
                    title
            ]
    }
}
