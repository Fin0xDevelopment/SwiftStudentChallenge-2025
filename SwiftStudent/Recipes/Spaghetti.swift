//
//  Spaghetti.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct SpaghettiView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("Spaghetti")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Spaghetti")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Spaghetti for insulin resistance is a healthy and filling version of classic dishes, prepared with whole grain or vegetable pasta.")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 200g whole-grain spaghetti")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon olive oil")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 clove garlic, minced")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 small onion, finely chopped")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 200g lean ground turkey or chicken")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 can (400g) crushed tomatoes")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon tomato paste")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon dried oregano")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon dried basi")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Salt and pepper to taste")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Fresh basil leaves for garnish")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Grated parmesan cheese")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- Bring a large pot of salted water to a boil. Add the whole-grain spaghetti and cook according to package instructions, typically for 8-10 minutes, until al dente.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- If you're using zucchini noodles, spiralize the zucchini and lightly sauté them in olive oil for 2-3 minutes until tender.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Drain the spaghetti and set it aside.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- In a large pan, heat olive oil over medium heat. Add the minced garlic and chopped onion, sautéing until fragrant and softened, about 2-3 minutes.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Add the lean ground turkey or chicken to the pan. Cook until browned and fully cooked, breaking it up with a spoon as it cooks.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Once the meat is cooked, stir in the crushed tomatoes, tomato paste, oregano, basil, salt, and pepper. Let the sauce simmer on low heat for 10-15 minutes, allowing the flavors to meld together.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Toss the cooked whole-grain spaghetti with the sauce. If using zucchini noodles, serve the sauce over the sautéed zucchini noodles.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Garnish with fresh basil leaves and a sprinkle of grated parmesan cheese if desired.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- This recipe provides a balanced, low-glycemic meal, perfect for those managing insulin resistance.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        Text("Good Luck!")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                    }
                    .padding(.horizontal, 40.0)
                    .opacity(isVisible ? 1 : 0)
                    .offset(y: isVisible ? 0 : 40)
                    .onAppear {
                    withAnimation(.easeOut(duration: 1.0)) {
                        isVisible = true
                        }
                    }
                }
            }
        }
        
    }
}

struct SpaghettiView_Previews: PreviewProvider {
    static var previews: some View {
        SpaghettiView()
    }
}
