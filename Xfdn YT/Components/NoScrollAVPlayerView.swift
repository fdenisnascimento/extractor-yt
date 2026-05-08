//
//  NoScrollAVPlayerView.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//

import AVKit

class NoScrollAVPlayerView: AVPlayerView {

    override func scrollWheel(
        with event: NSEvent
    ) {

        // Ignora scroll no player
    }
}
