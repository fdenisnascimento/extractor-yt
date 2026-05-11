import SwiftUI
import AVKit

struct InlinePlayerView: View {

    let file: DownloadedFile

    @Binding var expandedId: UUID?

    @State private var player: AVPlayer?

    var body: some View {

        VStack(spacing: 16) {

            // MARK: - Header

            HStack(alignment: .top) {

                VStack(
                    alignment: .leading,
                    spacing: 6
                ) {

                    Text(file.name)
                        .font(.headline)
                        .lineLimit(1)

                    Text(
                        file.isVideo
                        ? "Vídeo MP4"
                        : "Áudio MP3"
                    )
                    .font(.caption)
                    .foregroundColor(.gray)
                }

                Spacer()

                // MARK: - Stop

                Button {

                    player?.pause()

                    player?.seek(to: .zero)

                } label: {

                    Image(systemName: "stop.fill")
                }
                .buttonStyle(.bordered)

                // MARK: - Collapse

                Button {

                    withAnimation(.spring()) {

                        player?.pause()

                        expandedId = nil
                    }

                } label: {

                    Image(systemName: "xmark")
                }
                .buttonStyle(.borderedProminent)
            }

            // MARK: - Video

            if file.isVideo {

                if let player {

                    MacVideoPlayer(player: player)
                        .frame(height: 360)
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 24
                            )
                        )
                }

            } else {

                // MARK: - Audio

                if let player {

                    AudioPlayerView(
                        player: player,
                        title: file.name
                    )
                }
            }
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 28)
                .fill(
                    Color.white.opacity(0.04)
                )
        )
        .overlay {

            RoundedRectangle(cornerRadius: 28)
                .stroke(
                    Color.white.opacity(0.05),
                    lineWidth: 1
                )
        }
        .transition(
            .move(edge: .top)
            .combined(with: .opacity)
        )
        .onAppear {

            player = AVPlayer(url: file.url)

               MediaSessionManager.shared
                   .currentPlayer = player

               MediaSessionManager.shared
                   .setupRemoteTransportControls()

               MediaSessionManager.shared
                   .setupNowPlaying(
                       title: file.name
                   )

               player?.play()
        }
        .onDisappear {

            player?.pause()

            player = nil
        }
    }
}

