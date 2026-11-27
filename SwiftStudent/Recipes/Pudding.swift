//
//  Pudding.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct PuddingView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("Pudding")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Chia Pudding")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Chia Pudding with Almond Butter")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 2 tablespoons chia seeds")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1/2 cup unsweetened almond milk")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon almond butter")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- Mix chia seeds and almond milk in a jar or bowl.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Let it sit in the fridge overnight.")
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

struct PuddingView_Previews: PreviewProvider {
    static var previews: some View {
        PuddingView()
    }
}
