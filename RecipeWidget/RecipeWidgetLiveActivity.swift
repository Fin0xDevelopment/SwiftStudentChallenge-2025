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
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TimerAttributes.self) { context in
            VStack(alignment: .center, spacing: -2.0) {
                HStack(alignment: .center) {
                    VStack(alignment: .leading) {
                        Text("Timer")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .multilineTextAlignment(.leading)
                        
                        Text("InsulineRecipe")
                            .multilineTextAlignment(.leading)
                    }
                    VStack(alignment: .trailing) {
                        Text("\(context.state.timeRemaining / 60)m \(context.state.timeRemaining % 60)s")
                            .font(.largeTitle)
                            .padding()
                            .shadow(radius: 4)
                    }
                }
                ProgressView(value: Double(context.state.timeRemaining), total: Double(context.state.totalTime))
                    .progressViewStyle(LinearProgressViewStyle())
                    .frame(width: 400)
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded Region Left - Icons
                DynamicIslandExpandedRegion(.leading) {
                    HStack {
                        Image(systemName: "bell.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                            .foregroundColor(.blue)
                            .symbolEffect(.variableColor.reversing)
                        VStack(alignment: .leading) {
                            Text("Kitchen")
                                .fontWeight(.semibold)
                            Text("Timer")
                                .fontWeight(.semibold)
                        }
                    }
                }
                // Expanded Region Right - Wyświetlanie pozostałego czasu
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(context.state.timeRemaining % 3600)")
                        .font(.largeTitle)
                        .padding()
                }

                DynamicIslandExpandedRegion(.bottom) {
                    ProgressView(value: Double(context.state.timeRemaining), total: Double(context.state.totalTime))
                        .progressViewStyle(LinearProgressViewStyle())
                        .frame(width: 400)
                }

            } compactLeading: {
                Image(systemName: "timer")
                    .foregroundColor(.blue)
            } compactTrailing: {
                Text("\(context.state.timeRemaining % 3600)")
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


