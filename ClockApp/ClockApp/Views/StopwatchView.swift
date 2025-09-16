import SwiftUI

struct StopwatchView: View {
    @StateObject private var controller = StopwatchController()

    var body: some View {
        VStack(spacing: 20) {
            // Elapsed time
            Text(controller.elapsedDisplay)
                .font(.system(size: 56, weight: .bold, design: .monospaced))
                .accessibilityIdentifier("elapsedLabel")

            // Start/Stop + Reset row
            HStack(spacing: 12) {
                Button(action: controller.toggleStartStop) {
                    Text(controller.startStopTitle)
                        .font(.title2).bold()
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .buttonStyle(.borderedProminent)

                Button(action: controller.reset) {
                    Image(systemName: "arrow.counterclockwise")
                        .imageScale(.large)
                        .padding(10)
                        .foregroundColor(.red)
                }
                .buttonStyle(.bordered)
                .tint(.orange)   // small orange reset button
                .accessibilityIdentifier("resetButton")
            }

            // Save Lap
            Button(action: { controller.saveLap() }) {
                Label("Save Lap", systemImage: "flag")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.bordered)

            // Laps list + total
            List {
                Section("Laps") {
                    // ✅ Force the non-binding initializer via enumerated()
                    ForEach(Array(controller.lapStore.laps.enumerated()), id: \.element.id) { _, lap in
                        LapRow(lap: lap) // read-only row (no bindings)
                    }
                    .onDelete(perform: controller.deleteLap(at:)) // swipe-to-delete
                }

                Section {
                    HStack {
                        Text("Total of laps")
                        Spacer()
                        Text(controller.totalLapDisplay)
                            .font(.system(.body, design: .monospaced))
                    }
                }
            }
            .listStyle(.insetGrouped)
        }
        .padding()
        .navigationTitle("Clock")
        .toolbar { EditButton() }
    }
}

private struct LapRow: View {
    let lap: Lap
    var body: some View {
        HStack {
            
            Spacer()
            Text(TimeFormatting.mmSSms(lap.elapsedTime))
                .font(.system(.body, design: .monospaced))
        }
        .contextMenu {
        }
    }
}

struct StopwatchView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView { StopwatchView() }
    }
}
