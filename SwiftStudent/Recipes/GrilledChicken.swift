//
//  Spaghetti.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct GrilledChickenView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("grilledchicken")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Grilled Chicken")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Chicken in yogurt sauce with buckwheat.")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 1 chicken breast")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon olive oil")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Salt and pepper to taste")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon garlic powder")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 bunch asparagus")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- Season the chicken breast with olive oil, salt, pepper, and garlic powder.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- the asparagus for 3-5 minutes until tender but crisp.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Serve the grilled chicken with the asparagus and a squeeze of lemon.")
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

struct GrilledChickenView_Previews: PreviewProvider {
    static var previews: some View {
        GrilledChickenView()
    }
}
