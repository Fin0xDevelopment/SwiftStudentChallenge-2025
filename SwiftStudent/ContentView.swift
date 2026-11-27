//
//  ContentView.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI
import ActivityKit

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var selectedCategory: String? = nil
    @State private var showNextPage = false
    @State private var isVisible = false
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    @Environment(\.dismiss) private var dismiss
    @AppStorage("ShoppingList", store: UserDefaults(suiteName: "group.com.example.ShoppingList")) var ShoppingList = 0
    var body: some View {
        NavigationStack {
            VStack {
                ProfileHeader()
                    .opacity(isVisible ? 1 : 0)
                    .onAppear {
                    withAnimation(.easeOut(duration: 1.0)) {
                        isVisible = true
                        }
                }
                Spacer()
                
                if selectedTab == 0 {
                    CookbookView()
                } else if selectedTab == 1 {
                    SearchView()
                        .font(.largeTitle)
                } else if selectedTab == 2 {
                    RecipeView()
                }
                Spacer()
                HStack {
                    Spacer()
                    VStack {
                        Button(action: {
                            let generator = UIImpactFeedbackGenerator(style: .rigid)
                            generator.impactOccurred()
                            selectedTab = 0
                        }) {
                            Image(systemName: "house.fill")
                                .font(.title)
                                .foregroundColor(selectedTab == 0 ? .blue : .gray)
                                .frame(width: 30.0, height: 30.0)
                        }
                        Text("Home")
                            .font(.caption)
                            .foregroundColor(selectedTab == 0 ? .blue : .gray)
                    }
                    .padding()
                    Spacer()
                    VStack {
                        Button(action: {
                            let generator = UIImpactFeedbackGenerator(style: .rigid)
                            generator.impactOccurred()
                            selectedTab = 1
                        }) {
                            Image(systemName: "magnifyingglass")
                                .font(.title)
                                .foregroundColor(selectedTab == 1 ? .blue : .gray)
                                .frame(width: 30.0, height: 30.0)
                        }
                        Text("Search")
                            .font(.caption)
                            .foregroundColor(selectedTab == 1 ? .blue : .gray)
                    }
                    .padding()
                    Spacer()
                    VStack {
                        Button(action: {
                            let generator = UIImpactFeedbackGenerator(style: .rigid)
                            generator.impactOccurred()
                            selectedTab = 2
                        }) {
                            Image(systemName: "brain.head.profile")
                                .font(.title)
                                .foregroundColor(selectedTab == 2 ? .blue : .gray)
                        }
                        Text("AI")
                            .font(.caption)
                            .foregroundColor(selectedTab == 2 ? .blue : .gray)
                    }
                    .padding()
                    Spacer()
                }
                .frame(height: 60)
                .background(Color.white)
                .cornerRadius(24)
                .shadow(radius: 4)
            }
            .edgesIgnoringSafeArea(.bottom)
            .padding(.bottom, 4.0)
            .padding(.horizontal, 16.0)
            .fullScreenCover(isPresented: .init(
                get: { !hasSeenOnboarding },
                set: { _ in hasSeenOnboarding = true }
            )) {
                OnboardingView()
            }
            .preferredColorScheme(.light)
        }}
}

struct ProfileHeader: View {
    var body: some View {
        HStack {
            HStack(alignment: .center) {
            Image("InsulineRecipe")
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
                .cornerRadius(10)
                .padding(.trailing, -2)
            
                Text("InsulineRecipe")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.black)
            }
            .padding(.leading, 8)
            
            Spacer()
            
        }
        .padding()
        .background(Color.white)
        .cornerRadius(24)
        .shadow(radius: 4)
        .padding(.top, 20)
    }
}

struct CookbookView: View {
    @State private var showNextPage = false
    @State private var showRecipeOne = false
    @State private var showRecipeBakedSalmon = false
    @State private var showRecipeAvocado = false
    @State private var showRecipeYogurt = false
    @State private var showRecipePudding = false
    @State private var showRecipeGrilledChicken = false
    @State private var showRecipeNoodles = false
    @State private var showRecipeRice = false
    @State private var showingTimer = false
    @State private var showingList = false
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack() {
                    HStack {
                        Button(action: {
                            showingTimer.toggle()
                        }) {
                            Card(title: "Kitchen Timer")
                        }
                        .padding(.trailing, 4)
                        .foregroundColor(.black)
                        .sheet(isPresented: $showingTimer) {
                            NavigationView {
                            TimerView(showingTimer: $showingTimer)
                            }
                        }
                        
                        Button(action: {
                            showingList.toggle()
                        }) {
                            Card(title: "Shopping list")
                        }.padding(.leading, 4)
                        .foregroundColor(.black)
                        .sheet(isPresented: $showingList) {
                            NavigationView {
                                ShoppingListView(showingList: $showingList)
                            }
                        }
                    }
                }
                .padding(.horizontal, 18.0)
                .padding(.top, 14.0)
                
                VStack(alignment: .leading) {
                    Text("Breakfast")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        .padding(.leading)
                        .padding(.top)
                        .padding(.bottom, -16.0)
                    ScrollView(.horizontal) {
                        HStack(alignment: .center, spacing: 20) {
                            
                            NavigationLink(destination: AvocadoView()) {
                                RecipeCard(title: "Avocado & Egg", imageName: "avocado", description: "Avocado and Egg sandwich.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                            NavigationLink(destination: YogurtView()) {
                                RecipeCard(title: "Yogurt & Nuts", imageName: "Yogurt", description: "Greek Yogurt with Berries & Nuts.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                            NavigationLink(destination: PuddingView()) {
                                RecipeCard(title: "Chia Pudding", imageName: "Pudding", description: "Chia Pudding with Almond Butter.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                        }
                        .padding()
                    }
                }
                
                VStack(alignment: .leading) {
                    Text("Lunch")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        .padding(.leading)
                        .padding(.top)
                        .padding(.bottom, -16.0)
                    ScrollView(.horizontal) {
                        HStack(alignment: .center, spacing: 20) {
                            
                            NavigationLink(destination: SpaghettiView()) {
                                RecipeCard(title: "Spaghetti", imageName: "Spaghetti", description: "Spaghetti for insulin resistance is a healthy and filling version of classic dishes, prepared with whole grain or vegetable pasta.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                            NavigationLink(destination: ChickenView()) {
                                RecipeCard(title: "Chicken", imageName: "Chicken", description: "Chicken in yogurt sauce with buckwheat.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                            NavigationLink(destination: BakedSalmonView()) {
                                RecipeCard(title: "Baked salmon", imageName: "BakedSalmon", description: "Baked salmon with lemon and dill, served with steamed vegetables and creamy cauliflower puree instead of classic potatoes. A low glycemic index and healthy omega-3 fatty acids help regulate sugar.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                        }
                        .padding()
                    }
                }
                VStack(alignment: .leading) {
                    Text("Dinner")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        .padding(.leading)
                        .padding(.top)
                        .padding(.bottom, -16.0)
                    ScrollView(.horizontal) {
                        HStack(alignment: .center, spacing: 20) {
                            
                            NavigationLink(destination: GrilledChickenView()) {
                                RecipeCard(title: "Grilled Chicken", imageName: "grilledchicken", description: "Grilled Chicken with Steamed Asparagus.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                            NavigationLink(destination: NoodlesView()) {
                                RecipeCard(title: "Noodles", imageName: "noodles", description: "Zucchini Noodles with Pesto and Salmon.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                            NavigationLink(destination: RiceView()) {
                                RecipeCard(title: "Rice", imageName: "Rice", description: "Cauliflower Rice Stir-Fry with Shrimp.")
                            }
                            .contentShape(Rectangle())
                            .foregroundColor(.black)
                            
                        }
                        .padding()
                    }
                }
                VStack {
                    Image(systemName: "exclamationmark.warninglight")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 40, height: 40)
                        .foregroundColor(.blue)
                        .symbolEffect(.variableColor.reversing)
                    Text("Would you like to suggest a recipe?")
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                    Text("Write to support.")
                        .multilineTextAlignment(.center)
                }
                .padding(.bottom, 16.0)
            }
        }
    }
}

struct SearchView: View {
    @State private var isVisible = false
    @State private var searchText = ""
    @State private var recipes = [
        Recipe(title: "Chia Pudding", description: "Chia Pudding with Almond Butter."),
        Recipe(title: "Chicken", description: "Chicken in yogurt sauce and buckwheat."),
        Recipe(title: "Grilled Chicken", description: "Grilled Chicken with Stemed Asparagus."),
        Recipe(title: "Noodles", description: "Zucchini Noodles with Pesto and Salmon"),
        Recipe(title: "Rice", description: "Cauliflower Rice Stir-Fry with Shrimp.")
    ]

    
    var filteredRecipes: [Recipe] {
        if searchText.isEmpty {
            return recipes
        } else {
            return recipes.filter { $0.title.lowercased().contains(searchText.lowercased()) }
        }
    }
    
    var body: some View {
        VStack {
            SearchBar(searchText: $searchText)
                .padding(.horizontal)
            
            List(filteredRecipes) { recipe in
                RecipeRow(recipe: recipe)
            }
            .listStyle(PlainListStyle())
            .offset(y: isVisible ? 0 : 40)
            .onAppear {
            withAnimation(.easeOut(duration: 1.0)) {
                isVisible = true
                }
            }
        }
    }
}

struct RecipeRow: View {
    var recipe: Recipe
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(recipe.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.black)
                
                Text(recipe.description)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
            .padding(.leading, 10)
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(radius: 5)
        .padding(.vertical, 4)
    }
}

struct SearchBar: View {
    @Binding var searchText: String
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.blue)
                .font(.system(size: 24))
            TextField("Search for recipes...", text: $searchText)
                .font(.system(size: 24))
                .padding(8)
                .cornerRadius(8)
                .padding(.horizontal, 8)
        }
        .padding(.horizontal)
        .frame(height: 44)
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 5)
        .padding(.top, 16.0)
    }
}

struct Recipe: Identifiable {
    var id = UUID()
    var title: String
    var description: String
}

struct Card: View {
    var title: String
    var body: some View {
        
        VStack(alignment: .center) {
            Text(title)
                .font(.headline)
                .multilineTextAlignment(.center)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(radius: 4)
    }
}

struct RecipeCard: View {
    let title: String
    let imageName: String
    let description: String

    var body: some View {
        VStack {
            Image(imageName)
                .resizable()
                .frame(width: 150, height: 150)
                .cornerRadius(16)

            Text(title)
                .font(.headline)
                .padding(.top, 5)

            Text(description)
                .font(.subheadline)
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 16)
        }
        .frame(width: 200, height: 250)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(radius: 4)
    }
}

#Preview {
    ContentView()
}
