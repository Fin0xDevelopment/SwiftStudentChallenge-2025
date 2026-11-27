//
//  Avocado.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct NoodlesView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("noodles")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Noodles")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Zucchini Noodles with Pesto and Salmon")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 1 zucchini, spiralized into noodles")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 small salmon fillet")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon olive oil")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Salt and pepper to taste")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- Heat olive oil in a pan and cook the salmon fillet for 4-5 minutes per side until fully cooked.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- In a separate pan, sauté the zucchini noodles for 2-3 minutes until tender.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Toss the zucchini noodles with pesto and top with the cooked salmon.")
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

struct NoodlesView_Previews: PreviewProvider {
    static var previews: some View {
        NoodlesView()
    }
}
