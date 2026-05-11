import Foundation
import AVFoundation
import MediaPlayer

public final class MediaSessionManager {
    public static let shared = MediaSessionManager()

    public weak var currentPlayer: AVPlayer? {
        didSet {
            if let oldValue = oldValue, let observer = timeObserver {
                oldValue.removeTimeObserver(observer)
                timeObserver = nil
            }
            startProgressUpdates()
        }
    }

    private var timeObserver: Any?

    private init() {}

    public func setupRemoteTransportControls() {
        let center = MPRemoteCommandCenter.shared()

        center.playCommand.removeTarget(nil)
        center.pauseCommand.removeTarget(nil)
        center.togglePlayPauseCommand.removeTarget(nil)
        center.nextTrackCommand.removeTarget(nil)
        center.previousTrackCommand.removeTarget(nil)
        center.changePlaybackPositionCommand.removeTarget(nil)

        center.playCommand.addTarget { [weak self] _ in
            guard let self = self, let player = self.currentPlayer else { return .commandFailed }
            if player.timeControlStatus != .playing {
                player.play()
                self.updateNowPlayingElapsedTime()
                return .success
            }
            return .commandFailed
        }
        center.playCommand.isEnabled = true

        center.pauseCommand.addTarget { [weak self] _ in
            guard let self = self, let player = self.currentPlayer else { return .commandFailed }
            if player.timeControlStatus != .paused {
                player.pause()
                self.updateNowPlayingElapsedTime()
                return .success
            }
            return .commandFailed
        }
        center.pauseCommand.isEnabled = true

        center.togglePlayPauseCommand.addTarget { [weak self] _ in
            guard let self = self, let player = self.currentPlayer else { return .commandFailed }
            switch player.timeControlStatus {
            case .playing:
                player.pause()
                self.updateNowPlayingElapsedTime()
                return .success
            case .paused, .waitingToPlayAtSpecifiedRate:
                player.play()
                self.updateNowPlayingElapsedTime()
                return .success
            @unknown default:
                return .commandFailed
            }
        }
        center.togglePlayPauseCommand.isEnabled = true

        center.nextTrackCommand.addTarget { [weak self] _ in
            guard let self = self, let player = self.currentPlayer,
                  let duration = player.currentItem?.duration, duration.isNumeric else { return .commandFailed }
            let currentTime = player.currentTime()
            let newTime = CMTimeAdd(currentTime, CMTime(seconds: 15, preferredTimescale: currentTime.timescale))
            let clampedTime = CMTimeMinimum(newTime, duration)
            player.seek(to: clampedTime)
            return .success
        }
        center.nextTrackCommand.isEnabled = true

        center.previousTrackCommand.addTarget { [weak self] _ in
            guard let self = self, let player = self.currentPlayer else { return .commandFailed }
            let currentTime = player.currentTime()
            let newTime = CMTimeSubtract(currentTime, CMTime(seconds: 15, preferredTimescale: currentTime.timescale))
            let zeroTime = CMTime(seconds: 0, preferredTimescale: currentTime.timescale)
            let clampedTime = CMTimeMaximum(newTime, zeroTime)
            player.seek(to: clampedTime)
            return .success
        }
        center.previousTrackCommand.isEnabled = true

        center.changePlaybackPositionCommand.addTarget { [weak self] event in
            guard let self = self, let player = self.currentPlayer,
                  let positionEvent = event as? MPChangePlaybackPositionCommandEvent else { return .commandFailed }
            let time = CMTime(seconds: positionEvent.positionTime, preferredTimescale: CMTimeScale(NSEC_PER_SEC))
            player.seek(to: time)
            return .success
        }
        center.changePlaybackPositionCommand.isEnabled = true

        #if !os(macOS)
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            // Ignore
        }
        #endif
    }

    public func setupNowPlaying(title: String) {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            var info: [String: Any] = [:]

            if let player = self.currentPlayer {
                let elapsed = CMTimeGetSeconds(player.currentTime())
                if elapsed.isFinite && elapsed >= 0 {
                    info[MPNowPlayingInfoPropertyElapsedPlaybackTime] = elapsed
                }
                let rate: Float = player.timeControlStatus == .playing ? 1.0 : 0.0
                info[MPNowPlayingInfoPropertyPlaybackRate] = rate
            } else {
                info[MPNowPlayingInfoPropertyPlaybackRate] = 0.0
            }

            info[MPMediaItemPropertyTitle] = title

            if let duration = self.currentPlayer?.currentItem?.asset.duration, duration.isNumeric {
                let seconds = CMTimeGetSeconds(duration)
                if seconds.isFinite && seconds > 0 {
                    info[MPMediaItemPropertyPlaybackDuration] = seconds
                }
            }

            MPNowPlayingInfoCenter.default().nowPlayingInfo = info
        }
    }

    public func updateNowPlayingElapsedTime() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self,
                  var info = MPNowPlayingInfoCenter.default().nowPlayingInfo,
                  let player = self.currentPlayer else { return }

            let elapsed = CMTimeGetSeconds(player.currentTime())
            if elapsed.isFinite && elapsed >= 0 {
                info[MPNowPlayingInfoPropertyElapsedPlaybackTime] = elapsed
            }
            info[MPNowPlayingInfoPropertyPlaybackRate] = (player.timeControlStatus == .playing ? 1.0 : 0.0)

            MPNowPlayingInfoCenter.default().nowPlayingInfo = info
        }
    }

    public func teardown() {
        let center = MPRemoteCommandCenter.shared()
        center.playCommand.removeTarget(nil)
        center.pauseCommand.removeTarget(nil)
        center.togglePlayPauseCommand.removeTarget(nil)
        center.nextTrackCommand.removeTarget(nil)
        center.previousTrackCommand.removeTarget(nil)
        center.changePlaybackPositionCommand.removeTarget(nil)

        if let observer = timeObserver {
            currentPlayer?.removeTimeObserver(observer)
            timeObserver = nil
        }

        DispatchQueue.main.async {
            MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
        }
    }

    private func startProgressUpdates() {
        guard let player = currentPlayer else { return }
        if let observer = timeObserver {
            player.removeTimeObserver(observer)
            timeObserver = nil
        }
        timeObserver = player.addPeriodicTimeObserver(forInterval: CMTime(seconds: 1, preferredTimescale: CMTimeScale(NSEC_PER_SEC)), queue: .main) { [weak self] _ in
            self?.updateNowPlayingElapsedTime()
        }
    }
}
