import SwiftUI

struct RecipeView: View {
    @State private var ingredients: String = ""
    @State private var recipe: String = "The generated recipe will appear here."
    @State private var isLoading = false
    @State private var isVisible = false
    let tastyAPIService = TastyAPIService()

    var body: some View {
        NavigationView {
            VStack {
                TextField("Enter the ingredients, e.g. chicken, onion, pepper'", text: $ingredients)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                Button(action: {
                    generateRecipe()
                }) {
                    Text("Generate")
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(16)
                }
                .padding()
                .disabled(isLoading)

                if isLoading {
                    ProgressView()
                        .padding()
                }

                ScrollView {
                    Text(recipe)
                        .padding()
                }

                Spacer()
            }
            .navigationTitle("AI Recipes")
            .offset(y: isVisible ? 0 : 40)
            .onAppear {
            withAnimation(.easeOut(duration: 1.0)) {
                isVisible = true
                }
            }
        }
    }

    private func generateRecipe() {
        guard !ingredients.isEmpty else { return }
        isLoading = true
        tastyAPIService.fetchRecipe(for: ingredients) { response in
            DispatchQueue.main.async {
                recipe = response ?? "Failed to generate recipe."
                isLoading = false
            }
        }
    }
}

#Preview {
    RecipeView()
}
