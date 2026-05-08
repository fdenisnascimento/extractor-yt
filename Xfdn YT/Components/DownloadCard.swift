import SwiftUI

struct DownloadCard: View {

    @ObservedObject var item: DownloadItem

    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            HStack {

                VStack(alignment: .leading, spacing: 8) {

                    Text(item.title)
                        .font(.headline)

                    HStack {

                        Text(item.format.rawValue)

                        Text(statusText)
                    }
                    .foregroundColor(.gray)
                }

                Spacer()

                Text(
                    "\(Int(item.progress * 100))%"
                )
                .bold()
            }

            ProgressView(value: item.progress)

            HStack {

                Text(item.speed)

                Spacer()

                Text(item.eta)
            }
            .font(.caption)
            .foregroundColor(.gray)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    Color.white.opacity(0.05)
                )
        )
    }

    var statusText: String {

        switch item.status {

        case .waiting:
            return "Aguardando"

        case .downloading:
            return "Baixando"

        case .completed:
            return "Concluído"

        case .paused:
            return "Pausado"

        case .error:
            return "Erro"
        }
    }
}
