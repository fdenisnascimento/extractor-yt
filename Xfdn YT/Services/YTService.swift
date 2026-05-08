//
//  YTService.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//

import Foundation

class YTService {

    static let shared = YTService()

    let ytDlpPath = "/opt/homebrew/bin/yt-dlp"
    let ffmpegPath = "/opt/homebrew/bin/ffmpeg"

    func download(
        item: DownloadItem,
        completion: @escaping () -> Void
    ) {

        let process = Process()

        process.executableURL = URL(
            fileURLWithPath: ytDlpPath
        )

        process.environment = [
            "PATH": "/opt/homebrew/bin:/usr/bin:/bin",
            "HOME": NSHomeDirectory()
        ]

        process.currentDirectoryURL = URL(
            fileURLWithPath: NSHomeDirectory()
        )

        let downloadsFolder = AppSettings.shared.downloadPath
        
        try? FileManager.default.createDirectory(
            atPath: downloadsFolder,
            withIntermediateDirectories: true
        )

        var arguments: [String] = []

        arguments += [
            "--force-ipv4",
            "--newline",
            "--no-playlist"
        ]

        // MARK: - MP3

        if item.format == .mp3 {

            arguments += [
                "-x",
                "--audio-format",
                "mp3"
            ]

        } else {

            // MARK: - MP4

            arguments += [

                "-f",
                "bestvideo[vcodec*=avc1]+bestaudio[acodec*=mp4a]/mp4",

                "--merge-output-format",
                "mp4"
            ]
        }

        arguments += [

            "--ffmpeg-location",
            ffmpegPath,

            "-o",
            "\(downloadsFolder)/%(title)s.%(ext)s",

            item.url
        ]

        process.arguments = arguments

        print(arguments)

        let pipe = Pipe()

        process.standardOutput = pipe
        process.standardError = pipe
        process.standardInput = nil

        pipe.fileHandleForReading.readabilityHandler = {
            [weak self] handle in

            let data = handle.availableData

            if data.isEmpty {
                return
            }

            guard let output = String(
                data: data,
                encoding: .utf8
            ) else {
                return
            }

            print(output)

            DispatchQueue.main.async {

                item.logs += output

                self?.parseOutput(
                    output: output,
                    item: item
                )
            }
        }

        process.terminationHandler = {
            process in

            pipe.fileHandleForReading.readabilityHandler = nil

            DispatchQueue.main.async {

                item.process = nil

                if process.terminationStatus == 0 {

                    item.progress = 1
                    item.status = .completed

                } else {

                    item.status = .error

                    item.logs +=
                    "\nErro no processo (\(process.terminationStatus))"
                }

                completion()
            }
        }

        item.process = process

        do {

            item.status = .downloading

            try process.run()

        } catch {

            DispatchQueue.main.async {

                item.status = .error

                item.logs +=
                "\nErro: \(error.localizedDescription)"

                completion()
            }
        }
    }

    // MARK: - Parse Output

    func parseOutput(
        output: String,
        item: DownloadItem
    ) {

        let cleanOutput = output
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )

        // MARK: - Título do vídeo

        if item.title == "Carregando..." {

            if output.contains("[youtube]"),
               output.contains(": Downloading webpage") {

                let parts = output
                    .components(separatedBy: ":")

                if let first = parts.first {

                    let title = first
                        .replacingOccurrences(
                            of: "[youtube]",
                            with: ""
                        )
                        .trimmingCharacters(
                            in: .whitespacesAndNewlines
                        )

                    if !title.isEmpty {

                        item.title = title
                    }
                }
            }
        }

        // MARK: - Progress

        if output.contains("[download]") {

            let regex = try? NSRegularExpression(
                pattern: #"(\d{1,3}\.\d+)%"#
            )

            let nsrange = NSRange(
                output.startIndex..<output.endIndex,
                in: output
            )

            if let match = regex?.firstMatch(
                in: output,
                range: nsrange
            ) {

                if let range = Range(
                    match.range(at: 1),
                    in: output
                ) {

                    let value = String(output[range])

                    item.progress =
                    (Double(value) ?? 0) / 100
                }
            }
        }

        // MARK: - Velocidade

        if let speedRange =
            output.range(
                of: #"(\d+(\.\d+)?[KMG]iB/s)"#,
                options: .regularExpression
            ) {

            item.speed = String(
                output[speedRange]
            )
        }

        // MARK: - ETA

        if let etaRange =
            output.range(
                of: #"ETA\s(\d+:\d+)"#,
                options: .regularExpression
            ) {

            item.eta = String(
                output[etaRange]
            )
        }

        // MARK: - Destination

        if output.contains("Destination") {

            print("Arquivo salvo")
        }

        // MARK: - Error

        if cleanOutput.lowercased().contains("error") {

            item.status = .error
        }
    }
}
