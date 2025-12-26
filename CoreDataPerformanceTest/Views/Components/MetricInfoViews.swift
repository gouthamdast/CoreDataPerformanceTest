import SwiftUI

// MARK: - Execution Time Info
struct ExecutionTimeInfoView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "clock.fill")
                                .font(.largeTitle)
                                .foregroundColor(.blue)
                            Text("Execution Time")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                        }
                        Text("How long the operation took to complete")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 8)

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("What it measures", systemImage: "timer")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text("The total wall-clock time from when the operation starts until it completes. This includes all database operations, object creation, relationship management, and context saves.")
                            .foregroundColor(.secondary)

                        InfoBox(
                            title: "Why it matters",
                            content: "Lower execution time means faster app responsiveness. Users notice delays over 100ms, so optimizing this metric directly improves user experience.",
                            color: .blue
                        )
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("Performance Guidelines", systemImage: "gauge.medium")
                            .font(.title2)
                            .fontWeight(.semibold)

                        PerformanceRow(range: "< 0.1s", rating: "Excellent", color: .green, description: "Imperceptible to users")
                        PerformanceRow(range: "0.1s - 0.5s", rating: "Good", color: .blue, description: "Slight delay, acceptable")
                        PerformanceRow(range: "0.5s - 2s", rating: "Fair", color: .orange, description: "Noticeable, needs optimization")
                        PerformanceRow(range: "> 2s", rating: "Poor", color: .red, description: "Frustrating user experience")
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("Optimization Tips", systemImage: "lightbulb.fill")
                            .font(.title2)
                            .fontWeight(.semibold)

                        TipRow(icon: "arrow.down.circle.fill", tip: "Use batch operations instead of individual saves")
                        TipRow(icon: "figure.run", tip: "Perform heavy operations on background threads")
                        TipRow(icon: "arrow.3.trianglepath", tip: "Reset context periodically during bulk inserts")
                        TipRow(icon: "speedometer", tip: "Use relationship prefetching to reduce query count")
                    }
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

// MARK: - Memory Used Info
struct MemoryUsedInfoView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "memorychip.fill")
                                .font(.largeTitle)
                                .foregroundColor(.green)
                            Text("Memory Used")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                        }
                        Text("Memory consumed during the operation")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 8)

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("What it measures", systemImage: "chart.bar.fill")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text("The difference in memory usage between the start and end of the operation. This represents the net memory retained by the operation.")
                            .foregroundColor(.secondary)

                        InfoBox(
                            title: "How it's calculated",
                            content: "Memory Used = Final Memory - Initial Memory. If the result is negative (memory was freed), it's shown as 0.",
                            color: .green
                        )
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("Why KB values are normal", systemImage: "checkmark.circle.fill")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.green)

                        Text("Seeing memory in KB (not MB or GB) is GOOD! Here's why:")
                            .fontWeight(.semibold)

                        VStack(alignment: .leading, spacing: 12) {
                            FeatureRow(
                                icon: "arrow.clockwise",
                                title: "Context Resets",
                                description: "The app saves and resets context every 10 users, clearing memory"
                            )
                            FeatureRow(
                                icon: "cpu",
                                title: "Background Context",
                                description: "Uses temporary contexts that are discarded after operations"
                            )
                            FeatureRow(
                                icon: "bolt.fill",
                                title: "Core Data Faulting",
                                description: "Objects are kept as lightweight placeholders until accessed"
                            )
                        }
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("When to worry", systemImage: "exclamationmark.triangle.fill")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.orange)

                        WarningRow(threshold: "> 50 MB", issue: "Memory leak or inefficient loading")
                        WarningRow(threshold: "Growing each test", issue: "Objects not being released")
                        WarningRow(threshold: "App crashes", issue: "Out of memory - reduce batch size")
                    }
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

// MARK: - Peak Memory Info
struct PeakMemoryInfoView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "chart.line.uptrend.xyaxis")
                                .font(.largeTitle)
                                .foregroundColor(.purple)
                            Text("Peak Memory")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                        }
                        Text("Highest memory usage during operation")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 8)

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("What it measures", systemImage: "waveform.path.ecg")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text("The maximum memory spike that occurred at any point during the operation, even if it was temporary.")
                            .foregroundColor(.secondary)

                        InfoBox(
                            title: "Why it differs from Memory Used",
                            content: "Memory Used shows final retained memory, while Peak Memory shows the highest point. Peak can be much higher if the operation creates temporary objects that are later released.",
                            color: .purple
                        )
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("Example Scenario", systemImage: "text.book.closed.fill")
                            .font(.title2)
                            .fontWeight(.semibold)

                        VStack(alignment: .leading, spacing: 12) {
                            ScenarioStep(step: "1", description: "Start: 50 MB baseline")
                            ScenarioStep(step: "2", description: "Load 1000 objects: Spike to 75 MB", highlight: true)
                            ScenarioStep(step: "3", description: "Save and reset context: Drop to 52 MB")
                            ScenarioStep(step: "4", description: "End: 52 MB")
                        }
                        .padding(.vertical, 8)

                        HStack(spacing: 20) {
                            ResultBadge(label: "Memory Used", value: "2 MB", color: .green)
                            ResultBadge(label: "Peak Memory", value: "25 MB", color: .purple)
                        }

                        Text("Peak Memory captures that 75 MB spike in step 2, showing the true memory requirements of the operation.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .italic()
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("Optimization Tips", systemImage: "wrench.and.screwdriver.fill")
                            .font(.title2)
                            .fontWeight(.semibold)

                        TipRow(icon: "arrow.down.to.line", tip: "Save and reset context more frequently to reduce peaks")
                        TipRow(icon: "square.stack.3d.down.right", tip: "Process data in smaller batches")
                        TipRow(icon: "trash", tip: "Use autoreleasepool for tight loops")
                    }
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

// MARK: - Query Count Info
struct QueryCountInfoView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "number.circle.fill")
                                .font(.largeTitle)
                                .foregroundColor(.orange)
                            Text("Query Count")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                        }
                        Text("Number of database queries executed")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 8)

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("What it measures", systemImage: "server.rack")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text("The total number of fetch requests sent to the database during the operation. Each query has overhead, so fewer queries = better performance.")
                            .foregroundColor(.secondary)

                        InfoBox(
                            title: "The N+1 Problem",
                            content: "Without prefetching, fetching 100 users and their posts requires 101 queries (1 for users + 100 individual queries for each user's posts). Prefetching reduces this to just 2 queries!",
                            color: .orange
                        )
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("Query Count Guidelines", systemImage: "chart.bar.doc.horizontal")
                            .font(.title2)
                            .fontWeight(.semibold)

                        ComparisonRow(
                            operation: "Fetch 100 Users + Posts",
                            withoutPrefetch: "~101 queries",
                            withPrefetch: "2 queries",
                            improvement: "50x faster"
                        )
                        ComparisonRow(
                            operation: "Deep Traversal (Users→Posts→Comments)",
                            withoutPrefetch: "~6,101 queries",
                            withPrefetch: "3 queries",
                            improvement: "2000x faster"
                        )
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("Query Types", systemImage: "list.bullet.rectangle")
                            .font(.title2)
                            .fontWeight(.semibold)

                        QueryTypeRow(
                            type: "Fetch Request",
                            description: "SELECT queries to retrieve objects",
                            example: "fetch(CDUser.fetchRequest())"
                        )
                        QueryTypeRow(
                            type: "Relationship Fault",
                            description: "Lazy loading when accessing relationships",
                            example: "user.posts triggers a query"
                        )
                        QueryTypeRow(
                            type: "Count Request",
                            description: "COUNT queries for object counts",
                            example: "getObjectCounts()"
                        )
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 16) {
                        Label("Optimization Tips", systemImage: "bolt.fill")
                            .font(.title2)
                            .fontWeight(.semibold)

                        TipRow(icon: "link", tip: "Use relationshipKeyPathsForPrefetching for relationships")
                        TipRow(icon: "square.stack", tip: "Batch fetch related objects with IN predicates")
                        TipRow(icon: "eye.slash", tip: "Avoid accessing relationships in loops without prefetching")
                    }
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

// MARK: - Supporting Views

struct PerformanceRow: View {
    let range: String
    let rating: String
    let color: Color
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(color)
                .frame(width: 12, height: 12)
                .padding(.top, 4)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(range)
                        .fontWeight(.semibold)
                    Text("•")
                        .foregroundColor(.secondary)
                    Text(rating)
                        .foregroundColor(color)
                        .fontWeight(.medium)
                }
                .font(.subheadline)
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

struct TipRow: View {
    let icon: String
    let tip: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)
            Text(tip)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .frame(width: 20)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

struct WarningRow: View {
    let threshold: String
    let issue: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundColor(.orange)
                .frame(width: 20)

            VStack(alignment: .leading, spacing: 4) {
                Text(threshold)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(issue)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

struct ScenarioStep: View {
    let step: String
    let description: String
    var highlight: Bool = false

    var body: some View {
        HStack(spacing: 12) {
            Text(step)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(width: 24, height: 24)
                .background(highlight ? Color.purple : Color.blue)
                .clipShape(Circle())

            Text(description)
                .font(.subheadline)
                .foregroundColor(highlight ? .purple : .secondary)
                .fontWeight(highlight ? .semibold : .regular)
        }
    }
}

struct ResultBadge: View {
    let label: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
            Text(value)
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundColor(color)
        }
        .padding(8)
        .background(color.opacity(0.1))
        .cornerRadius(8)
    }
}

struct ComparisonRow: View {
    let operation: String
    let withoutPrefetch: String
    let withPrefetch: String
    let improvement: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(operation)
                .font(.subheadline)
                .fontWeight(.semibold)

            HStack(spacing: 12) {
                ComparisonBadge(label: "Without", value: withoutPrefetch, color: .red)
                Image(systemName: "arrow.right")
                    .foregroundColor(.secondary)
                ComparisonBadge(label: "With", value: withPrefetch, color: .green)
            }

            Text(improvement)
                .font(.caption)
                .foregroundColor(.green)
                .fontWeight(.semibold)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}

struct ComparisonBadge: View {
    let label: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
            Text(value)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(color)
        }
    }
}

struct QueryTypeRow: View {
    let type: String
    let description: String
    let example: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(type)
                .font(.subheadline)
                .fontWeight(.semibold)
            Text(description)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(example)
                .font(.caption)
                .foregroundColor(.blue)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(4)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}

#Preview("Execution Time") {
    ExecutionTimeInfoView()
}

#Preview("Memory Used") {
    MemoryUsedInfoView()
}

#Preview("Peak Memory") {
    PeakMemoryInfoView()
}

#Preview("Query Count") {
    QueryCountInfoView()
}
