//
//  SettingsView.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//


import SwiftUI
import AppKit

struct SettingsView: View {

    @ObservedObject var settings =
        AppSettings.shared

    var body: some View {

        VStack(alignment: .leading, spacing: 24) {

            Text("Configurações")
                .font(.largeTitle)
                .bold()

            VStack(alignment: .leading, spacing: 12) {

                Text("Pasta de downloads")
                    .font(.headline)

                Text(settings.downloadPath)
                    .foregroundColor(.gray)
                    .lineLimit(2)

                Button {
                    selectFolder()
                } label: {
                    Label(
                        "Escolher Pasta",
                        systemImage: "folder"
                    )
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                Color.white.opacity(0.05)
            )
            .cornerRadius(20)

            Spacer()
        }
        .padding(32)
    }

    func selectFolder() {

        let panel = NSOpenPanel()

        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false

        if panel.runModal() == .OK {

            if let url = panel.url {

                settings.downloadPath = url.path
            }
        }
    }
}
