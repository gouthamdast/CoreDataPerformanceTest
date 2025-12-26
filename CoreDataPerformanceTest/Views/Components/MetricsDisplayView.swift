import SwiftUI

struct MetricsDisplayView: View {
    let metrics: MetricsSnapshot?
    @State private var showingTimeInfo = false
    @State private var showingMemoryInfo = false
    @State private var showingPeakMemoryInfo = false
    @State private var showingQueriesInfo = false
    @State private var showingObjectsInfo = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Current Metrics")
                .font(.headline)

            if let metrics = metrics {
                HStack {
                    MetricRowWithInfo(
                        title: "Time",
                        value: metrics.formattedExecutionTime,
                        icon: "clock.fill",
                        showingInfo: $showingTimeInfo
                    )
                    Spacer()
                    MetricRowWithInfo(
                        title: "Memory",
                        value: metrics.formattedMemoryUsed,
                        icon: "memorychip.fill",
                        showingInfo: $showingMemoryInfo
                    )
                }

                HStack {
                    MetricRowWithInfo(
                        title: "Peak Memory",
                        value: metrics.formattedPeakMemory,
                        icon: "chart.line.uptrend.xyaxis",
                        showingInfo: $showingPeakMemoryInfo
                    )
                    Spacer()
                    MetricRowWithInfo(
                        title: "Queries",
                        value: "\(metrics.queryCount)",
                        icon: "number.circle.fill",
                        showingInfo: $showingQueriesInfo
                    )
                }

                MetricRowWithInfo(
                    title: "Objects",
                    value: "\(metrics.objectCount)",
                    icon: "cube.fill",
                    showingInfo: $showingObjectsInfo
                )
            } else {
                Text("No metrics available. Run a test to see results.")
                    .foregroundColor(.secondary)
                    .italic()
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
        .sheet(isPresented: $showingTimeInfo) {
            ExecutionTimeInfoView()
        }
        .sheet(isPresented: $showingMemoryInfo) {
            MemoryUsedInfoView()
        }
        .sheet(isPresented: $showingPeakMemoryInfo) {
            PeakMemoryInfoView()
        }
        .sheet(isPresented: $showingQueriesInfo) {
            QueryCountInfoView()
        }
        .sheet(isPresented: $showingObjectsInfo) {
            ObjectsInfoView()
        }
    }
}

struct MetricRow: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .monospacedDigit()
            }
        }
    }
}

struct MetricRowWithInfo: View {
    let title: String
    let value: String
    let icon: String
    @Binding var showingInfo: Bool

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)

            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 4) {
                    Text(title)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Button(action: {
                        showingInfo = true
                    }) {
                        Image(systemName: "info.circle.fill")
                            .font(.caption2)
                            .foregroundColor(.blue)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .monospacedDigit()
            }
        }
    }
}
