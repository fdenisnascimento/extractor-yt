import SwiftUI

struct LibraryView: View {

    @StateObject var manager =
        LibraryManager.shared

    @State private var selectedFileId: UUID?

    var body: some View {

        VStack(alignment: .leading, spacing: 24) {

            HStack {

                VStack(alignment: .leading) {

                    Text("Biblioteca")
                        .font(.largeTitle)
                        .bold()

                    Text("Arquivos baixados")
                        .foregroundColor(.gray)
                }

                Spacer()

                Button {

                    manager.loadFiles()

                } label: {

                    Label(
                        "Atualizar",
                        systemImage: "arrow.clockwise"
                    )
                }
            }

            ScrollView {

                LazyVStack(spacing: 20) {

                    ForEach(manager.files) {
                        file in

                        VStack(spacing: 16) {

                            LibraryCard(
                                file: file,
                                expanded:
                                    selectedFileId == file.id
                            ) {

                                if selectedFileId == file.id {

                                    selectedFileId = nil

                                } else {

                                    selectedFileId = file.id
                                }
                            }

                            if selectedFileId == file.id {

                                InlinePlayerView(
                                    file: file,
                                    expandedId: $selectedFileId
                                )
                                    .transition(
                                        .move(edge: .top)
                                        .combined(with: .opacity)
                                    )
                            }
                        }
                    }
                }
            }
        }
        .padding(32)
        .onAppear {

            manager.loadFiles()
        }
        .scrollIndicators(.hidden)
    }
}
