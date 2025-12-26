import SwiftUI

struct LiveMemoryView: View {
    let memoryUsage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Live Memory Usage", systemImage: "memorychip")
                .font(.headline)

            HStack(spacing: 16) {
                Image(systemName: "memorychip.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.green)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Current App Memory")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(memoryUsage)
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                        .monospacedDigit()
                }

                Spacer()

                // Live indicator
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 8, height: 8)
                    Text("Live")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

#Preview {
    LiveMemoryView(memoryUsage: "45.2 MB")
}
