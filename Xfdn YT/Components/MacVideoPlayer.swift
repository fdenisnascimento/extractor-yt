//
//  MacVideoPlayer.swift
//  Xfdn YT
//
//  Created by Denis Nascimento on 08/05/26.
//


import SwiftUI
import AVKit

struct MacVideoPlayer: NSViewRepresentable {

    let player: AVPlayer
    

    func makeNSView(
        context: Context
    ) -> AVPlayerView {

        let view = NoScrollAVPlayerView()

        view.player = player

        view.controlsStyle = .floating

        view.allowsPictureInPicturePlayback = true

        view.showsFullScreenToggleButton = true

        view.videoGravity = .resizeAspect

        return view
    }

    func updateNSView(
        _ nsView: AVPlayerView,
        context: Context
    ) {

        nsView.player = player
    }
}
