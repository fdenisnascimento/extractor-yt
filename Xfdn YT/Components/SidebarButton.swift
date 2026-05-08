import SwiftUI

struct SidebarButton: View {

    let icon: String
    let title: String
    let selected: Bool
    let action: () -> Void

    var body: some View {

        Button(action: action) {

            HStack(spacing: 14) {

                Image(systemName: icon)
                    .font(.title3)

                Text(title)
                    .fontWeight(.medium)

                Spacer()
            }
            .foregroundColor(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
            .background(
                Group {

                    if selected {

                        LinearGradient(
                            colors: [
                                .purple.opacity(0.7),
                                .blue.opacity(0.7)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )

                    } else {

                        Color.clear
                    }
                }
            )
            .cornerRadius(16)
        }
        .buttonStyle(.plain)
    }
}
