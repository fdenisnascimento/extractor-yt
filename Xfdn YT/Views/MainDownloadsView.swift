//
//  MainDownloadsView.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//

import SwiftUI

struct MainDownloadsView: View {

    @State private var url = ""

    @State private var format: DownloadFormat = .mp3

    @ObservedObject var manager =
        DownloadManager.shared

    var body: some View {

        VStack(spacing: 24) {

            VStack(alignment: .leading, spacing: 8) {

                Text("YouTube Audio Extractor")
                    .font(.system(size: 42, weight: .bold))

                Text("Baixe áudio (MP3) ou vídeo (MP4)")
                    .foregroundColor(.gray)
                    .font(.title3)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            HStack {

                TextField(
                    "Cole a URL do YouTube",
                    text: $url
                )
                .padding()
                .background(
                    Color.white.opacity(0.05)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            Color.blue.opacity(0.3),
                            lineWidth: 1
                        )
                )
                .cornerRadius(16)

                Picker(
                    "",
                    selection: $format
                ) {

                    Text("MP3")
                        .tag(DownloadFormat.mp3)

                    Text("MP4")
                        .tag(DownloadFormat.mp4)
                }
                .frame(width: 120)

                Button {

                    manager.addDownload(
                        url: url,
                        format: format
                    )

                    url = ""

                } label: {

                    Text("Adicionar")
                        .padding(.horizontal)
                }
                .buttonStyle(.borderedProminent)
            }

            ScrollView {

                LazyVStack(spacing: 16) {

                    ForEach(manager.downloads) {
                        item in

                        DownloadCard(item: item)
                    }
                }
            }

            Spacer()
        }
        .padding(32)
    }
}
