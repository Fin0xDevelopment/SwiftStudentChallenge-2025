//
//  Chicken.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct ChickenView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("Chicken")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Chicken")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Chicken in yogurt sauce with buckwheat.")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 2 chicken breasts")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon olive oil")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon garlic powder")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon paprika")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon dried oregano")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Salt and pepper to taste")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 zucchini, sliced")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Salt and pepper to taste")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Fresh lemon juice")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Fresh parsley for garnish")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- Season the chicken breasts with salt, pepper, paprika, and dried oregano. Set aside for a few minutes to allow the seasoning to absorb.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Heat the olive oil in a large skillet over medium heat. Once hot, add the chicken breasts. Cook for 5-6 minutes on each side or until the chicken is fully cooked and golden brown. Remove the chicken from the skillet and set aside.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("-  the same skillet, add the chopped onion, garlic, zucchini, and red bell pepper. Sauté for about 5-7 minutes until the vegetables soften but still maintain some crunch.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Once the vegetables are ready, slice the chicken into thin strips and add it back into the skillet with the vegetables. Stir everything together, and let the chicken warm up for a couple of minutes.")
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

struct ChickenView_Previews: PreviewProvider {
    static var previews: some View {
        ChickenView()
    }
}
