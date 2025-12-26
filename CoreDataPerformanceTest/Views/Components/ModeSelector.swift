import SwiftUI

struct ModeSelector: View {
    @Binding var selectedMode: TestMode

    var body: some View {
        Picker("Mode", selection: $selectedMode) {
            Text("Core Data").tag(TestMode.coreData)
            Text("Manual").tag(TestMode.manual)
        }
        .pickerStyle(.segmented)
        .padding()
    }
}
