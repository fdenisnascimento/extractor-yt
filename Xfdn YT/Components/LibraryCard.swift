//
//  LibraryCard.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//

import SwiftUI

struct LibraryCard: View {

    let file: DownloadedFile
    let expanded: Bool
    let onPlay: () -> Void
    

    var body: some View {

        HStack(spacing: 18) {

            ZStack {

                RoundedRectangle(cornerRadius: 18)
                    .fill(
                        file.isVideo
                        ? Color.blue.opacity(0.3)
                        : Color.purple.opacity(0.3)
                    )
                    .frame(width: 70, height: 70)

                Image(systemName:
                    file.isVideo
                    ? "video.fill"
                    : "music.note"
                )
                .font(.title)
            }

            VStack(alignment: .leading, spacing: 8) {

                Text(file.name)
                    .font(.headline)
                    .lineLimit(1)

                HStack {

                    Text(file.size)

                    Text("•")

                    Text(
                        file.createdAt.formatted(
                            date: .abbreviated,
                            time: .shortened
                        )
                    )
                }
                .foregroundColor(.gray)
                .font(.caption)
            }

            Spacer()

            Button {
                withAnimation(.spring()) {

                    onPlay()
                }
            } label: {
                Image(systemName: "play.fill")
            }
            .buttonStyle(.borderedProminent)

            Button {

                NSWorkspace.shared.activateFileViewerSelecting([
                    file.url
                ])

            } label: {
                Image(systemName: "folder")
            }
            .buttonStyle(.bordered)
        }
        .padding(20)
        .background(
            Color.white.opacity(0.05)
        )
        .cornerRadius(24)
    }
}
