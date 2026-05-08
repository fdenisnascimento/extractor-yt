//
//  DownloadItem.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//

import Foundation
import SwiftUI
import Combine

enum DownloadStatus {
    case waiting
    case downloading
    case paused
    case completed
    case error
}

enum DownloadFormat: String, CaseIterable {
    case mp3 = "MP3"
    case mp4 = "MP4"
}

class DownloadItem: ObservableObject, Identifiable {

    let id = UUID()

    @Published var url: String
    @Published var title: String = "Carregando..."
    @Published var progress: Double = 0
    @Published var speed: String = ""
    @Published var eta: String = ""
    @Published var status: DownloadStatus = .waiting
    @Published var format: DownloadFormat = .mp3
    @Published var logs: String = ""

    var process: Process?

    init(url: String, format: DownloadFormat) {
        self.url = url
        self.format = format
    }
}
