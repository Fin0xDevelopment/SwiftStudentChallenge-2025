import SwiftUI
import ActivityKit
import WidgetKit

struct TimerAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var timeRemaining: Int
        var totalTime: Int
    }
    var name: String
}

struct TimerWidgetLiveActivity: Widget {
    @State private var timeRemaining = 0
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TimerAttributes.self) { context in
            VStack {
                Text("\(timeRemaining / 60) min \(timeRemaining % 60) sec")
                    .font(.largeTitle)
                    .padding()
                ProgressView(value: Double(context.state.timeRemaining), total: Double(context.state.totalTime))
                    .progressViewStyle(LinearProgressViewStyle())
                    .frame(width: 150)
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded Region Left
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: "bell.fill")
                        .foregroundColor(.yellow)
                }
                // Expanded Region Right - Displaying Time Remaining
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(timeRemaining / 60) min \(timeRemaining % 60) sec")
                        .font(.largeTitle)
                        .padding()
                }
                // Expanded Region Bottom - Progress Bar
                DynamicIslandExpandedRegion(.bottom) {
                    ProgressView(value: Double(context.state.timeRemaining), total: Double(context.state.totalTime))
                        .progressViewStyle(LinearProgressViewStyle())
                        .frame(width: 120)
                }
            } compactLeading: {
                Image(systemName: "timer")
                    .foregroundColor(.blue)
            } compactTrailing: {
                Text("\(timeRemaining / 60) min \(timeRemaining % 60) sec")
                    .font(.largeTitle)
                    .padding()
            } minimal: {
                Image(systemName: "hourglass")
                    .foregroundColor(.white)
            }
        }

    }

}

#Preview("Timer Notification", as: .content, using: TimerAttributes(name: "Kitchen Timer")) {
   TimerWidgetLiveActivity()
} contentStates: {
    TimerAttributes.ContentState(timeRemaining: 30, totalTime: 60)
    TimerAttributes.ContentState(timeRemaining: 10, totalTime: 60)
}


