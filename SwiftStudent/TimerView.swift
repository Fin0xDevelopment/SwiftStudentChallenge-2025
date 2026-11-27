import SwiftUI
import AVFoundation
import BackgroundTasks
import ActivityKit
import WidgetKit

struct TimerAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var timeRemaining: Int
        var totalTime: Int
        var isRunning: Bool
    }
    var name: String
}

struct TimerView: View {
    @Binding var showingTimer: Bool
    @State private var minutes = 1
    @State private var seconds = 0
    @State private var timeRemaining = 0
    @State private var timerRunning = false
    @State private var timer: Timer? = nil
    @State private var audioPlayer: AVAudioPlayer?
    @State private var isVisible = false
    @State private var activity: Activity<TimerAttributes>? = nil
    private let sharedUserDefaults = UserDefaults(suiteName: "group.com.example.ShoppingList")
    private let timerEndKey = "TimerEndTime"
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Kitchen Timer")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                Text("Add Timer")
                    .font(.title3)
                HStack {
                    Picker("Minutes", selection: $minutes) {
                        ForEach(0..<60, id: \.self) { Text("\($0) min") }
                    }
                    .pickerStyle(WheelPickerStyle())
                    .frame(width: 100)
                    
                    Picker("Seconds", selection: $seconds) {
                        ForEach(0..<60, id: \.self) { Text("\($0) sec") }
                    }
                    .pickerStyle(WheelPickerStyle())
                    .frame(width: 100)
                }
                .padding(.bottom, -24)
                
                Text("\(timeRemaining / 60) min \(timeRemaining % 60) sec")
                    .font(.largeTitle)
                    .padding()
                
                if timerRunning {
                    Button("Stop") {
                        stopTimer()
                    }
                    .font(.title3)
                    .padding()
                    .frame(width: 150)
                    .background(Color.red)
                    .foregroundColor(.white)
                    .clipShape(Capsule())
                } else {
                    Button("Start") {
                        startTimer()
                    }
                    .font(.title3)
                    .padding()
                    .frame(width: 150)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .clipShape(Capsule())
                }
                
                Spacer()
            }
            .opacity(isVisible ? 1 : 0)
            .offset(y: isVisible ? 0 : 40)
            .onAppear {
                withAnimation(.easeOut(duration: 1.0)) {
                    isVisible = true
                }
                loadTimerState()
            }
            .navigationBarItems(leading: Button(action: {
                showingTimer = false
            }) {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("Back")
                }
            })
        }
    }
    
    func startTimer() {
        if !timerRunning {
            let totalTime = (minutes * 60) + seconds
            timeRemaining = totalTime // Ustaw początkowy czas
            let endTime = Date().timeIntervalSince1970 + Double(totalTime)
            sharedUserDefaults?.set(endTime, forKey: timerEndKey)
            
            // Uruchom Live Activity tylko raz
            if activity == nil {
                startLiveActivity()
            }
        }
        
        timerRunning = true
        
        if timer == nil {
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                updateTimer()
                updateLiveActivity()
            }
        }
    }
    
    func updateTimer() {
        guard let endTime = sharedUserDefaults?.double(forKey: timerEndKey) else { return }
        
        let currentTime = Date().timeIntervalSince1970
        let remaining = Int(endTime - currentTime)
        
        timeRemaining = max(remaining, 0)
        
        if timeRemaining <= 0 {
            stopTimer()
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
        timerRunning = false
        sharedUserDefaults?.removeObject(forKey: timerEndKey)
        
        // Najpierw zakończ Live Activity
        Task {
            if let currentActivity = activity {
                await currentActivity.end(
                    using: TimerAttributes.ContentState(
                        timeRemaining: 0,
                        totalTime: (minutes * 60) + seconds,
                        isRunning: false
                    ),
                    dismissalPolicy: .immediate // To wymusi natychmiastowe usunięcie Live Activity
                )
                self.activity = nil // Ważne: wyzeruj referencję do aktywności
            }
        }
        
        playAlarmSound()
    }
    
    func loadTimerState() {
        guard let endTime = sharedUserDefaults?.double(forKey: timerEndKey), endTime > Date().timeIntervalSince1970 else {
            timeRemaining = 0
            timerRunning = false
            return
        }
        
        updateTimer()
        
        if timeRemaining > 0 && timer == nil {
            timerRunning = true
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                updateTimer()
            }
        }
    }
    
    func playAlarmSound() {
        guard let soundURL = Bundle.main.url(forResource: "InsulineRecipeAlarm", withExtension: "mp3") else {
            print("No sound file found")
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
            audioPlayer?.play()
        } catch {
            print("Error Sound: \(error.localizedDescription)")
        }
    }
    
    func startLiveActivity() {
        let totalTime = (minutes * 60) + seconds
        timeRemaining = totalTime  // Dodane: ustaw początkowy czas
        
        let attributes = TimerAttributes(name: "Timer kuchenny")
        let contentState = TimerAttributes.ContentState(
            timeRemaining: totalTime,
            totalTime: totalTime,
            isRunning: true
        )
        
        do {
            let activity = try Activity<TimerAttributes>.request(
                attributes: attributes,
                contentState: contentState
            )
            self.activity = activity
            print("Rozpoczęto Live Activity: \(activity.id)")
        } catch {
            print("Błąd podczas uruchamiania Live Activity: \(error.localizedDescription)")
        }
    }
    
    func updateLiveActivity() {
        Task {
            let updatedState = TimerAttributes.ContentState(
                timeRemaining: timeRemaining,
                totalTime: (minutes * 60) + seconds,
                isRunning: timerRunning
            )
            
            // Aktualizuj tylko jeśli aktywność istnieje
            if let currentActivity = activity {
                await currentActivity.update(using: updatedState)
            }
        }
    }
}

struct TimerWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TimerAttributes.self) { context in
            VStack {
                Text("⏳ \(context.state.timeRemaining) sec")
                    .font(.largeTitle)
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text("⏳")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(context.state.timeRemaining) sec")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Remaining: \(context.state.timeRemaining) sec")
                }
            } compactLeading: {
                Text("⏳")
            } compactTrailing: {
                Text("\(context.state.timeRemaining)")
            } minimal: {
                Text("⏳")
            }
        }
    }
}
