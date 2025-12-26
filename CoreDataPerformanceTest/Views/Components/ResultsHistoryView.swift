import SwiftUI

struct ResultsHistoryView: View {
    let results: [TestResult]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Test Results History")
                .font(.headline)
                .padding(.horizontal)

            if results.isEmpty {
                Text("No test results yet. Run a test to see results here.")
                    .foregroundColor(.secondary)
                    .italic()
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding()
            } else {
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(results) { result in
                            ResultRow(result: result)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

struct ResultRow: View {
    let result: TestResult

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(result.testName)
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Spacer()

                Text(result.mode.rawValue)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(result.mode == .coreData ? Color.blue.opacity(0.2) : Color.green.opacity(0.2))
                    .foregroundColor(result.mode == .coreData ? .blue : .green)
                    .cornerRadius(8)
            }

            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Time")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Text(result.formattedExecutionTime)
                        .font(.caption)
                        .fontWeight(.medium)
                        .monospacedDigit()
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text("Memory")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Text(result.formattedMemory)
                        .font(.caption)
                        .fontWeight(.medium)
                        .monospacedDigit()
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text("Queries")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Text("\(result.queryCount)")
                        .font(.caption)
                        .fontWeight(.medium)
                        .monospacedDigit()
                }

                Spacer()

                Text(result.timestamp, style: .time)
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .monospacedDigit()
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}
