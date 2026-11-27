import SwiftUI

struct ShoppingListView: View {
    @State private var items: [String] = []
    @State private var newItem = ""
    @Binding var showingList: Bool
    @State private var isVisible = false
    
    // Używamy wspólnego UserDefaults z grupą
    private let sharedUserDefaults = UserDefaults(suiteName: "group.com.example.ShoppingList")
    private let itemsKey = "ShoppingListItems"
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Shopping List")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                Text("Add Products")
                    .font(.title3)
                HStack {
                    TextField("Add Product", text: $newItem)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.leading)

                    Button(action: addItem) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                    }
                    .padding(.trailing)
                }
                .padding(.top, -8)
                .padding()

                List {
                    ForEach(items, id: \.self) { item in
                        Text(item)
                    }
                    .onDelete(perform: deleteItem)
                }
            }
            .opacity(isVisible ? 1 : 0)
            .offset(y: isVisible ? 0 : 40)
            .onAppear {
                withAnimation(.easeOut(duration: 1.0)) {
                    isVisible = true
                }
                loadItems()  // Załaduj dane, kiedy widok pojawi się na ekranie
            }
            .navigationBarItems(leading: Button(action: {
                showingList = false
            }) {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("Back")
                }
            })
        }
    }

    // Funkcja do dodawania elementów
    func addItem() {
        guard !newItem.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        items.append(newItem)
        newItem = ""
        saveItems()  // Zapisz po dodaniu elementu
    }

    // Funkcja do usuwania elementów
    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
        saveItems()  // Zapisz po usunięciu elementu
    }

    // Zapisz przedmioty do wspólnego UserDefaults
    private func saveItems() {
        if let encoded = try? JSONEncoder().encode(items) {
            sharedUserDefaults?.set(encoded, forKey: itemsKey)
        }
    }

    // Załaduj przedmioty ze wspólnego UserDefaults
    private func loadItems() {
        if let savedItems = sharedUserDefaults?.data(forKey: itemsKey),
           let decodedItems = try? JSONDecoder().decode([String].self, from: savedItems) {
            items = decodedItems
        }
    }
}
