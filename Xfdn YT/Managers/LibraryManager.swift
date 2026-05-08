//
//  LibraryManager.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//

import Foundation
import SwiftUI
import Combine

class LibraryManager: ObservableObject {

    static let shared = LibraryManager()

    @Published var files: [DownloadedFile] = []

    func loadFiles() {

        let folder = AppSettings.shared.downloadPath

        let url = URL(fileURLWithPath: folder)

        do {

            let files = try FileManager.default
                .contentsOfDirectory(
                    at: url,
                    includingPropertiesForKeys: [
                        .creationDateKey,
                        .fileSizeKey
                    ]
                )

            self.files = files.compactMap {
                fileURL in

                // MARK: - Filter Extensions

                let ext = fileURL.pathExtension
                    .lowercased()

                guard [
                    "mp3",
                    "mp4",
                    "m4a"
                ].contains(ext) else {

                    return nil
                }

                // MARK: - File Values

                let values = try?
                    fileURL.resourceValues(
                        forKeys: [
                            .creationDateKey,
                            .fileSizeKey
                        ]
                    )

                let size =
                    values?.fileSize ?? 0

                let formatter =
                    ByteCountFormatter()

                formatter.countStyle = .file

                // MARK: - Build File Model

                return DownloadedFile(
                    url: fileURL,
                    name: fileURL.lastPathComponent,
                    size: formatter.string(
                        fromByteCount: Int64(size)
                    ),
                    createdAt:
                        values?.creationDate
                        ?? Date(),
                    isVideo: ext == "mp4"
                )
            }
            .sorted {

                $0.createdAt > $1.createdAt
            }

        } catch {

            print(error)
        }
    }
}
