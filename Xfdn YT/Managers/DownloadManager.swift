//
//  DownloadManager.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//


import Foundation
import Combine

class DownloadManager: ObservableObject {

    static let shared = DownloadManager()

    @Published var downloads: [DownloadItem] = []

    let maxSimultaneousDownloads = 3

    func addDownload(
        url: String,
        format: DownloadFormat
    ) {

        let item = DownloadItem(
            url: url,
            format: format
        )

        downloads.append(item)

        startNextDownloads()
    }

    func startNextDownloads() {

        let active = downloads.filter {
            $0.status == .downloading
        }

        guard active.count < maxSimultaneousDownloads else {
            return
        }

        let waiting = downloads.first {
            $0.status == .waiting
        }

        guard let item = waiting else {
            return
        }

        startDownload(item)

        startNextDownloads()
    }

    func startDownload(_ item: DownloadItem) {

        item.status = .downloading

        YTService.shared.download(item: item) {
            DispatchQueue.main.async {
                self.startNextDownloads()
            }
        }
    }
}
