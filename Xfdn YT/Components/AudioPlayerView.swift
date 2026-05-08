import SwiftUI
import AVFoundation
import Combine

struct AudioPlayerView: View {

    let player: AVPlayer

    let title: String

    @State private var isPlaying = true

    @State private var progress: Double = 0

    @State private var duration: Double = 1

    let timer = Timer.publish(
        every: 0.5,
        on: .main,
        in: .common
    ).autoconnect()

    var body: some View {

        HStack(spacing: 18) {

            // MARK: - Artwork

            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        colors: [
                            .purple,
                            .blue
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 70, height: 70)
                .overlay {

                    Image(systemName: "music.note")
                        .font(.title)
                        .foregroundColor(.white)
                }

            // MARK: - Content

            VStack(
                alignment: .leading,
                spacing: 12
            ) {

                Text(title)
                    .font(.headline)
                    .lineLimit(1)

                HStack(spacing: 14) {

                    // MARK: - Play

                    Button {

                        togglePlayback()

                    } label: {

                        Image(
                            systemName:
                                isPlaying
                                ? "pause.fill"
                                : "play.fill"
                        )
                        .font(.title3)
                        .foregroundColor(.white)
                    }
                    .buttonStyle(.plain)

                    // MARK: - Slider

                    Slider(
                        value: $progress,
                        in: 0...duration,
                        onEditingChanged: {
                            editing in

                            if !editing {

                                seekAudio()
                            }
                        }
                    )

                    // MARK: - Time

                    Text(
                        formatTime(progress)
                    )
                    .font(.caption)
                    .foregroundColor(.gray)
                    .frame(width: 50)
                }
            }
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 26)
                .fill(
                    Color.white.opacity(0.05)
                )
        )
        .onReceive(timer) { _ in

            updateProgress()
        }
    }

    // MARK: - Playback

    func togglePlayback() {

        if isPlaying {

            player.pause()

        } else {

            player.play()
        }

        isPlaying.toggle()
    }

    // MARK: - Seek

    func seekAudio() {

        let time = CMTime(
            seconds: progress,
            preferredTimescale: 600
        )

        player.seek(to: time)
    }

    // MARK: - Update Progress

    func updateProgress() {

        let current =
            player.currentTime().seconds

        if !current.isNaN {

            progress = current
        }

        if let total =
            player.currentItem?
            .duration
            .seconds,
           !total.isNaN {

            duration = total
        }
    }

    // MARK: - Format

    func formatTime(
        _ seconds: Double
    ) -> String {

        let mins =
            Int(seconds) / 60

        let secs =
            Int(seconds) % 60

        return String(
            format: "%02d:%02d",
            mins,
            secs
        )
    }
}
