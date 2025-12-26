# Core Data Performance Test

An educational iOS app that demonstrates and compares the performance implications of different Core Data relationship management strategies.

## 🎯 Purpose

This app is a performance testing and comparison tool designed to help developers understand the real-world performance differences between:
- **Core Data Mode**: Using Core Data's native relationship management
- **Manual Mode**: Using manual foreign keys and junction tables (traditional SQL approach)

## ✨ Features

### Two Testing Modes

#### Core Data Mode (Native Relationships)
- Automatic relationship maintenance
- Native cascade deletes
- Relationship prefetching
- Efficient object graph management

#### Manual Mode (Foreign Keys)
- Explicit foreign key attributes
- Manual relationship joins
- Junction tables for relationships
- Simulates traditional SQL database approach

### Six Performance Tests

1. **Insert Test** - Creates 6,100 objects (100 users, 1,000 posts, 5,000 comments)
2. **Fetch Without Prefetch** - Demonstrates the N+1 query problem (~101 queries)
3. **Fetch With Prefetch** - Shows optimization benefits (~2 queries, 50x faster)
4. **Deep Traversal** - Navigates through users → posts → comments
5. **Filtered Fetch** - Queries users with posts from the last 7 days
6. **Batch Delete** - Deletes 50 users with cascade

### Performance Metrics

Each test measures:
- ⏱️ **Execution Time** - How long the operation takes
- 💾 **Memory Used** - Memory consumed during operation
- 📈 **Peak Memory** - Highest memory spike
- 🔢 **Query Count** - Number of database queries executed
- 📦 **Objects** - Total objects created/processed

### Live Memory Monitoring

- Real-time memory usage display
- Updates every 500ms
- Large, readable format
- Monitor app health during tests

## 📊 Key Insights

- Relationship prefetching reduces queries from 101 to 2 (50x faster)
- Manual mode uses 2x storage due to junction tables
- Context resets prevent memory bloat during bulk inserts
- Core Data's cascade delete is more efficient than manual deletion
- The N+1 problem has massive performance impact

## 🛠️ Technical Details

- **Built with**: SwiftUI & Core Data
- **Minimum iOS**: 16.0+
- **Architecture**: MVVM pattern
- **Features**: Comprehensive info tooltips, monospaced metrics, results history

## 👥 Who Is This For?

- 🎓 **Students & Learners** - Understanding Core Data performance
- 🔨 **iOS Developers** - Optimizing Core Data in production apps
- 📈 **Performance Engineers** - Benchmarking data management strategies
- 📚 **Technical Educators** - Teaching Core Data best practices

## 🚀 Getting Started

1. Clone the repository
2. Open `CoreDataPerformanceTest.xcodeproj` in Xcode
3. Build and run on simulator or device
4. Tap the info button (ⓘ) for detailed app explanation
5. Select a mode (Core Data or Manual)
6. Run tests and compare results

## 📱 Screenshots

The app provides:
- Clean, card-based UI
- Live memory monitoring
- Detailed metrics with info buttons
- Comprehensive test results history
- Side-by-side mode comparison

## 🎓 Educational Value

This app demonstrates:
- Core Data relationship management
- N+1 query problem and solutions
- Memory management techniques
- Performance optimization strategies
- Prefetching benefits
- Cascade delete efficiency

## 📝 License

MIT License - Feel free to use for learning and educational purposes.

## 🤝 Contributing

This is an educational project. Contributions, issues, and feature requests are welcome!

## 📧 Contact

Built as a Core Data performance demonstration and educational tool.

---

**Note**: This app is designed for educational purposes to demonstrate Core Data performance characteristics. Run tests on a simulator or test device, not on production data.
