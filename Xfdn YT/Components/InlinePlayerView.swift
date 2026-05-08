import SwiftUI
import AVKit

struct InlinePlayerView: View {

    let file: DownloadedFile

    @Binding var expandedId: UUID?

    @State private var player: AVPlayer?

    var body: some View {

        VStack(spacing: 20) {

            // MARK: - Header

            HStack {

                VStack(
                    alignment: .leading,
                    spacing: 6
                ) {

                    Text(file.name)
                        .font(.headline)

                    Text(
                        file.isVideo
                        ? "Vídeo MP4"
                        : "Áudio MP3"
                    )
                    .foregroundColor(.gray)
                }

                Spacer()

                // MARK: - Stop

                Button {

                    player?.pause()

                    player?.seek(to: .zero)

                } label: {

                    Label(
                        "Stop",
                        systemImage: "stop.fill"
                    )
                }
                .buttonStyle(.bordered)

                // MARK: - Collapse

                Button {

                    withAnimation(.spring()) {

                        player?.pause()

                        expandedId = nil
                    }

                } label: {

                    Label(
                        "Fechar",
                        systemImage: "xmark"
                    )
                }
                .buttonStyle(.borderedProminent)
            }

            // MARK: - Video Player

            if file.isVideo {

                if let player {

                    MacVideoPlayer(player: player)
                        .frame(height: 420)
                        .cornerRadius(24)
                }

            } else {

                // MARK: - Audio Player

                VStack(spacing: 24) {

                    Image(systemName: "music.note")
                        .font(.system(size: 72))
                        .foregroundColor(.purple)

                    if let player {

                        MacVideoPlayer(player: player)
                            .frame(height: 70)
                            .cornerRadius(16)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(40)
                .background(
                    Color.white.opacity(0.04)
                )
                .cornerRadius(24)
            }
        }
        .padding(24)
        .background(
            Color.white.opacity(0.03)
        )
        .cornerRadius(28)
        .onAppear {

            player = AVPlayer(url: file.url)

            player?.play()
        }
        .onDisappear {

            player?.pause()

            player = nil
        }
    }
}
