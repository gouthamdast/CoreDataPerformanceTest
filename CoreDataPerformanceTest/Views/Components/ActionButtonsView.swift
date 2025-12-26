import SwiftUI

struct ActionButtonsView: View {
    @ObservedObject var viewModel: TestViewModel

    var body: some View {
        HStack(spacing: 12) {
            Button {
                viewModel.clearResults()
            } label: {
                Label("Clear Results", systemImage: "trash")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .disabled(viewModel.isRunningTest || viewModel.testResults.isEmpty)

            Button {
                Task {
                    await viewModel.resetAllData()
                }
            } label: {
                Label("Reset All Data", systemImage: "arrow.counterclockwise")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .disabled(viewModel.isRunningTest)
        }
        .padding()
    }
}
