import SwiftUI

struct AppInfoView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "info.circle.fill")
                                .font(.largeTitle)
                                .foregroundColor(.blue)
                            Text("About This App")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                        }
                        Text("Core Data Performance Testing Tool")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 8)

                    Divider()

                    // Purpose
                    VStack(alignment: .leading, spacing: 16) {
                        Label("What This App Does", systemImage: "target")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text("This app is a performance testing and comparison tool designed to help developers understand the performance implications of different Core Data relationship management strategies.")
                            .foregroundColor(.secondary)

                        InfoBox(
                            title: "Educational Tool",
                            content: "Built to demonstrate the real-world performance differences between Core Data's native relationships and manual foreign key management.",
                            color: .blue
                        )
                    }

                    Divider()

                    // Two Modes
                    VStack(alignment: .leading, spacing: 16) {
                        Label("Two Testing Modes", systemImage: "rectangle.split.2x1")
                            .font(.title2)
                            .fontWeight(.semibold)

                        ModeExplanation(
                            title: "Core Data Mode",
                            color: .blue,
                            description: "Uses Core Data's built-in relationship management",
                            features: [
                                "Automatic relationship maintenance",
                                "Native cascade deletes",
                                "Relationship prefetching",
                                "Efficient object graph management"
                            ]
                        )

                        ModeExplanation(
                            title: "Manual Mode",
                            color: .green,
                            description: "Uses manual foreign keys and junction tables",
                            features: [
                                "Explicit foreign key attributes",
                                "Manual relationship joins",
                                "Junction tables for relationships",
                                "Simulates traditional SQL approach"
                            ]
                        )
                    }

                    Divider()

                    // Tests
                    VStack(alignment: .leading, spacing: 16) {
                        Label("Six Performance Tests", systemImage: "stopwatch")
                            .font(.title2)
                            .fontWeight(.semibold)

                        TestExplanation(
                            name: "Insert Test",
                            icon: "square.and.arrow.down",
                            description: "Creates 6,100 objects (100 users, 1,000 posts, 5,000 comments)",
                            whatItTests: "Bulk insertion performance and memory management"
                        )

                        TestExplanation(
                            name: "Fetch Without Prefetch",
                            icon: "arrow.down.circle",
                            description: "Demonstrates the N+1 query problem",
                            whatItTests: "Impact of relationship faulting (~101 queries)"
                        )

                        TestExplanation(
                            name: "Fetch With Prefetch",
                            icon: "arrow.down.circle.fill",
                            description: "Uses relationship prefetching",
                            whatItTests: "Optimization benefits (~2 queries, 50x faster)"
                        )

                        TestExplanation(
                            name: "Deep Traversal",
                            icon: "arrow.turn.down.right",
                            description: "Navigates through users → posts → comments",
                            whatItTests: "Multi-level relationship performance"
                        )

                        TestExplanation(
                            name: "Filtered Fetch",
                            icon: "line.3.horizontal.decrease.circle",
                            description: "Queries users with recent posts",
                            whatItTests: "Complex predicate performance across relationships"
                        )

                        TestExplanation(
                            name: "Batch Delete",
                            icon: "trash",
                            description: "Deletes 50 users with cascade",
                            whatItTests: "Deletion performance and cascade efficiency"
                        )
                    }

                    Divider()

                    // Metrics
                    VStack(alignment: .leading, spacing: 16) {
                        Label("Performance Metrics", systemImage: "chart.bar.fill")
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text("Each test measures five key metrics:")
                            .foregroundColor(.secondary)

                        MetricItem(icon: "clock.fill", name: "Execution Time", description: "How long the operation takes")
                        MetricItem(icon: "memorychip.fill", name: "Memory Used", description: "Memory consumed during operation")
                        MetricItem(icon: "chart.line.uptrend.xyaxis", name: "Peak Memory", description: "Highest memory spike")
                        MetricItem(icon: "number.circle.fill", name: "Query Count", description: "Number of database queries")
                        MetricItem(icon: "cube.fill", name: "Objects", description: "Total objects created/processed")
                    }

                    Divider()

                    // Use Cases
                    VStack(alignment: .leading, spacing: 16) {
                        Label("Who Is This For?", systemImage: "person.3.fill")
                            .font(.title2)
                            .fontWeight(.semibold)

                        UseCaseRow(
                            icon: "graduationcap.fill",
                            title: "Students & Learners",
                            description: "Understanding Core Data performance characteristics"
                        )

                        UseCaseRow(
                            icon: "hammer.fill",
                            title: "iOS Developers",
                            description: "Optimizing Core Data in production apps"
                        )

                        UseCaseRow(
                            icon: "chart.line.uptrend.xyaxis.circle",
                            title: "Performance Engineers",
                            description: "Benchmarking different data management strategies"
                        )

                        UseCaseRow(
                            icon: "text.book.closed.fill",
                            title: "Technical Educators",
                            description: "Teaching Core Data best practices with live examples"
                        )
                    }

                    Divider()

                    // Key Insights
                    VStack(alignment: .leading, spacing: 16) {
                        Label("Key Insights You'll Discover", systemImage: "lightbulb.fill")
                            .font(.title2)
                            .fontWeight(.semibold)

                        InsightRow(insight: "Prefetching reduces queries from 101 to 2 (50x faster)")
                        InsightRow(insight: "Manual mode uses 2x storage due to junction tables")
                        InsightRow(insight: "Context resets prevent memory bloat during bulk inserts")
                        InsightRow(insight: "Core Data's cascade delete is more efficient than manual")
                        InsightRow(insight: "The N+1 problem has massive performance impact")
                    }

                    // Footer
                    VStack(spacing: 8) {
                        Text("Built with SwiftUI & Core Data")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Text("Educational Performance Testing Tool")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 16)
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

struct ModeExplanation: View {
    let title: String
    let color: Color
    let description: String
    let features: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundColor(color)

            Text(description)
                .font(.subheadline)
                .foregroundColor(.secondary)

            VStack(alignment: .leading, spacing: 6) {
                ForEach(features, id: \.self) { feature in
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.caption)
                            .foregroundColor(color)
                        Text(feature)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding()
        .background(color.opacity(0.1))
        .cornerRadius(8)
    }
}

struct TestExplanation: View {
    let name: String
    let icon: String
    let description: String
    let whatItTests: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 30)

            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text("Tests: \(whatItTests)")
                    .font(.caption)
                    .foregroundColor(.blue)
                    .italic()
            }
        }
    }
}

struct MetricItem: View {
    let icon: String
    let name: String
    let description: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 30)

            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

struct UseCaseRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.green)
                .frame(width: 30)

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

struct InsightRow: View {
    let insight: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "star.fill")
                .font(.caption)
                .foregroundColor(.yellow)

            Text(insight)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    AppInfoView()
}
