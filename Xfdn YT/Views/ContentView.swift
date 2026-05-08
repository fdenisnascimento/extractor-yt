import SwiftUI

struct ContentView: View {

    @State private var selected: SidebarItem = .downloads

    var body: some View {

        NavigationSplitView {

            SidebarView(selected: $selected)

        } detail: {

            switch selected {

                       case .downloads:
                           MainDownloadsView()
                
                        case .library:
                            LibraryView()

                       case .settings:
                           SettingsView()
                       }
        }
        .preferredColorScheme(.dark)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.07, green: 0.08, blue: 0.1),
                    Color(red: 0.11, green: 0.12, blue: 0.15)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}
