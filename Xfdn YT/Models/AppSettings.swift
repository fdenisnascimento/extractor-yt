//
//  AppSettings.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//

import Foundation
import SwiftUI
import Combine

class AppSettings: ObservableObject {

    static let shared = AppSettings()

    @Published var downloadPath: String {
        didSet {
            UserDefaults.standard.set(
                downloadPath,
                forKey: "downloadPath"
            )
        }
    }

    private init() {

        self.downloadPath =
            UserDefaults.standard.string(
                forKey: "downloadPath"
            )
            ?? FileManager.default.urls(
                for: .downloadsDirectory,
                in: .userDomainMask
            ).first!.path
    }
}
