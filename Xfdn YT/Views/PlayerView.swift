//
//  PlayerView.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//

import SwiftUI
import AVKit

struct PlayerView: View {

    let url: URL

    var body: some View {

        VideoPlayer(
            player: AVPlayer(url: url)
        )
        .ignoresSafeArea()
    }
}
