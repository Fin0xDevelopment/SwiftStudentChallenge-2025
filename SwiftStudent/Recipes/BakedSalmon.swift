//
//  BakedSalmon.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

//
//  Chicken.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct BakedSalmonView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("BakedSalmon")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Baked Salmon")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Baked salmon with lemon and dill, served with steamed vegetables and creamy cauliflower puree instead of classic potatoes. A low glycemic index and healthy omega-3 fatty acids help regulate sugar..")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 2 salmon fillets")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon olive oil")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon dried thyme")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon garlic powder")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Salt and pepper to taste")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 lemon")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Fresh parsley or dill for garnish")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 cup cherry tomatoes, halved")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 cup broccoli florets")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon balsamic vinegar")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- Set your oven to 400°F.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Place the salmon fillets on a baking sheet lined with parchment paper or aluminum foil. Drizzle olive oil over the fillets, then sprinkle with salt, pepper, garlic powder, and dried thyme.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("-  On the same baking sheet, arrange the broccoli florets and cherry tomatoes around the salmon fillets. Drizzle with a little more olive oil, and season with salt and pepper. You can also drizzle the balsamic vinegar over the veggies for extra flavor .")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Place the baking sheet in the preheated oven and bake for 15-20 minutes, or until the salmon is cooked through and flakes easily with a fork. The vegetables should be tender but still vibrant.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Squeeze fresh lemon juice over the salmon fillets and vegetables. Garnish with fresh parsley or dill.")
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

struct BakedSalmonView_Previews: PreviewProvider {
    static var previews: some View {
        BakedSalmonView()
    }
}
