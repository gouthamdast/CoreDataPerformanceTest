import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TestViewModel()
    @State private var showingAppInfo = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Mode Selector
                    ModeSelector(selectedMode: $viewModel.selectedMode)

                    // Test Buttons
                    TestButtonGrid(viewModel: viewModel)

                    // Live Memory Usage
                    LiveMemoryView(memoryUsage: viewModel.currentMemoryUsage)

                    // Current Metrics Display
                    MetricsDisplayView(metrics: viewModel.currentMetrics)

                    // Action Buttons
                    ActionButtonsView(viewModel: viewModel)

                    Divider()

                    // Results History
                    ResultsHistoryView(results: viewModel.testResults)
                        .frame(minHeight: 300)
                }
                .padding(.bottom, 20)
            }
            .navigationTitle("Core Data Performance")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAppInfo = true
                    }) {
                        Image(systemName: "info.circle")
                            .font(.title3)
                    }
                }
            }
            .sheet(isPresented: $showingAppInfo) {
                AppInfoView()
            }
            .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("OK") {
                    viewModel.errorMessage = nil
                }
            } message: {
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
