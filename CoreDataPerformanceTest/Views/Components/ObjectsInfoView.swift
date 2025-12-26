import SwiftUI

struct ObjectsInfoView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "cube.fill")
                                .font(.largeTitle)
                                .foregroundColor(.blue)
                            Text("Object Count")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                        }
                        Text("Why object counts differ between Core Data and Manual modes")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 8)

                    Divider()

                    // Core Data Mode
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Core Data Mode", systemImage: "checkmark.circle.fill")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.green)

                        Text("6,100 Objects")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)

                        VStack(alignment: .leading, spacing: 8) {
                            ObjectBreakdownRow(count: "100", label: "Users")
                            ObjectBreakdownRow(count: "1,000", label: "Posts")
                            ObjectBreakdownRow(count: "5,000", label: "Comments")
                        }
                        .padding(.vertical, 8)

                        InfoBox(
                            title: "How it works",
                            content: "Core Data uses built-in relationships. When you set post.user = user, the relationship is managed internally without creating additional objects.",
                            color: .green
                        )
                    }

                    Divider()

                    // Manual Mode
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Manual Mode", systemImage: "wrench.and.screwdriver.fill")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.orange)

                        Text("12,100 Objects")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)

                        VStack(alignment: .leading, spacing: 8) {
                            ObjectBreakdownRow(count: "100", label: "Users")
                            ObjectBreakdownRow(count: "1,000", label: "Posts")
                            ObjectBreakdownRow(count: "5,000", label: "Comments")
                            ObjectBreakdownRow(count: "1,000", label: "User-Post Relationships", highlight: true)
                            ObjectBreakdownRow(count: "5,000", label: "Post-Comment Relationships", highlight: true)
                        }
                        .padding(.vertical, 8)

                        InfoBox(
                            title: "How it works",
                            content: "Manual mode uses junction tables (like traditional SQL databases). Each relationship requires a separate database entity to link objects together using foreign keys.",
                            color: .orange
                        )
                    }

                    Divider()

                    // Impact Section
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Real-World Impact", systemImage: "chart.bar.fill")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)

                        ImpactRow(
                            icon: "cylinder.fill",
                            title: "Storage",
                            description: "Manual mode uses 2x storage due to junction tables"
                        )

                        ImpactRow(
                            icon: "speedometer",
                            title: "Performance",
                            description: "More objects = slower inserts and more complex queries"
                        )

                        ImpactRow(
                            icon: "trash.fill",
                            title: "Deletion",
                            description: "Manual mode must explicitly delete junction tables, Core Data cascades automatically"
                        )

                        ImpactRow(
                            icon: "arrow.triangle.branch",
                            title: "Complexity",
                            description: "Manual mode requires managing relationships yourself, Core Data handles it automatically"
                        )
                    }

                    // Bottom note
                    InfoBox(
                        title: "Why this matters",
                        content: "The object count difference demonstrates the overhead of manual relationship management. Core Data's native relationships are more efficient in terms of storage, performance, and code simplicity.",
                        color: .blue
                    )
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct ObjectBreakdownRow: View {
    let count: String
    let label: String
    var highlight: Bool = false

    var body: some View {
        HStack {
            Text("•")
                .foregroundColor(highlight ? .orange : .secondary)
            Text(count)
                .fontWeight(.semibold)
                .foregroundColor(highlight ? .orange : .primary)
            Text(label)
                .foregroundColor(highlight ? .orange : .secondary)
            Spacer()
        }
        .font(.subheadline)
    }
}

struct InfoBox: View {
    let title: String
    let content: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(color)
            Text(content)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.1))
        .cornerRadius(8)
    }
}

struct ImpactRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

#Preview {
    ObjectsInfoView()
}
