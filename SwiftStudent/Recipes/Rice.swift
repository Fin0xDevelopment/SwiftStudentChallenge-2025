//
//  Rice.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct RiceView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("Rice")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Rice")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Cauliflower Rice Stir-Fry with Shrimp")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 1 cup cauliflower rice")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 150g shrimp")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon olive oil")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1/4 cup diced onion")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- Heat olive oil in a pan and sauté the bell pepper and onion for 3-4 minutes..")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Add the shrimp and cook for 3-4 minutes until pink and cooked through.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Stir in the cauliflower rice and soy sauce, cooking for 2-3 minutes until heated through.")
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

struct RiceView_Previews: PreviewProvider {
    static var previews: some View {
        RiceView()
    }
}
