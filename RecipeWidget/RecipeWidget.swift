import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), shoppingList: loadShoppingList())
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), shoppingList: loadShoppingList())
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        var entries: [SimpleEntry] = []

        let currentDate = Date()
        for hourOffset in 0 ..< 5 {
            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
            let entry = SimpleEntry(date: entryDate, shoppingList: loadShoppingList())
            entries.append(entry)
        }

        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }

    private func loadShoppingList() -> [String] {
        let sharedUserDefaults = UserDefaults(suiteName: "group.com.example.ShoppingList")
        if let savedItems = sharedUserDefaults?.data(forKey: "ShoppingListItems"),
           let decodedItems = try? JSONDecoder().decode([String].self, from: savedItems) {
            return decodedItems
        }
        return []
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let shoppingList: [String]
}

struct RecipeWidgetEntryView: View {
    var entry: Provider.Entry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Shopping List")
                .font(.headline)
                .fontWeight(.bold)
                .padding(.bottom, 4)
            
            if entry.shoppingList.isEmpty {
                Text("No items yet!")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            } else {
                ForEach(entry.shoppingList.prefix(5), id: \ .self) { item in
                    Text("• \(item)")
                        .padding(.horizontal, 4)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                        .padding(.vertical, 4)
                }
            }
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 12).fill(Color(UIColor.systemBackground).opacity(0.8)))
        .shadow(radius: 4)
        .preferredColorScheme(.light)
    }
}

struct RecipeWidget: Widget {
    let kind: String = "RecipeWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            RecipeWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Shopping List Widget")
        .description("Displays items from your shopping list.")
    }
}

#Preview(as: .systemSmall) {
    RecipeWidget()
} timeline: {
    SimpleEntry(date: .now, shoppingList: ["1"])
    SimpleEntry(date: .now, shoppingList: ["5"])
}
