import SwiftUI

struct SidebarView: View {

    @Binding var selected: SidebarItem

    var body: some View {

        VStack(alignment: .leading, spacing: 24) {

            HStack(spacing: 16) {

                ZStack {

                    RoundedRectangle(cornerRadius: 18)
                        .fill(
                            LinearGradient(
                                colors: [
                                    .purple,
                                    .blue
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 58, height: 58)

                    Image(systemName: "music.note")
                        .font(.title)
                        .foregroundColor(.white)
                }

                VStack(alignment: .leading) {

                    Text("YouTube")
                        .font(.title2)
                        .bold()

                    Text("Extractor")
                        .foregroundColor(.gray)
                }
            }

            VStack(spacing: 10) {

                SidebarButton(
                    icon: "arrow.down.circle",
                    title: "Downloads",
                    selected: selected == .downloads
                ) {
                    selected = .downloads
                }

                SidebarButton(
                    icon: "play.square.stack",
                    title: "Biblioteca",
                    selected: selected == .library
                ) {
                    selected = .library
                }

                SidebarButton(
                    icon: "gearshape",
                    title: "Configurações",
                    selected: selected == .settings
                ) {
                    selected = .settings
                }
            }

            Spacer()

            VStack(alignment: .leading, spacing: 8) {

                Text("Downloads simultâneos")
                    .font(.headline)

                Text("3 downloads ativos")
                    .foregroundColor(.gray)
                    .font(.caption)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                Color.white.opacity(0.04)
            )
            .cornerRadius(18)
        }
        .padding(24)
        .frame(width: 280)
        .background(
            Color.black.opacity(0.15)
        )
    }
}
