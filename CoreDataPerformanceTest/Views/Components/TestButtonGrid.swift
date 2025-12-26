import SwiftUI

struct TestButtonGrid: View {
    @ObservedObject var viewModel: TestViewModel

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                TestButton(title: "Insert Test", icon: "plus.circle.fill") {
                    await viewModel.runInsertTest()
                }
                .disabled(viewModel.isRunningTest)

                TestButton(title: "Fetch w/o Prefetch", icon: "arrow.down.circle.fill") {
                    await viewModel.runFetchWithoutPrefetchTest()
                }
                .disabled(viewModel.isRunningTest)
            }

            HStack(spacing: 12) {
                TestButton(title: "Fetch w/ Prefetch", icon: "arrow.down.to.line.circle.fill") {
                    await viewModel.runFetchWithPrefetchTest()
                }
                .disabled(viewModel.isRunningTest)

                TestButton(title: "Deep Traversal", icon: "arrow.triangle.branch") {
                    await viewModel.runDeepTraversalTest()
                }
                .disabled(viewModel.isRunningTest)
            }

            HStack(spacing: 12) {
                TestButton(title: "Filtered Fetch", icon: "line.3.horizontal.decrease.circle.fill") {
                    await viewModel.runFilteredFetchTest()
                }
                .disabled(viewModel.isRunningTest)

                TestButton(title: "Batch Delete", icon: "trash.circle.fill") {
                    await viewModel.runBatchDeleteTest()
                }
                .disabled(viewModel.isRunningTest)
            }
        }
        .padding()
    }
}

struct TestButton: View {
    let title: String
    let icon: String
    let action: () async -> Void

    var body: some View {
        Button {
            Task {
                await action()
            }
        } label: {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                Text(title)
                    .font(.caption)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 80)
            .background(Color.blue.opacity(0.1))
            .foregroundColor(.blue)
            .cornerRadius(12)
        }
    }
}
