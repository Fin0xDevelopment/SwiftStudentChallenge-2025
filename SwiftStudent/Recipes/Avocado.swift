//
//  Avocado.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct AvocadoView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("avocado")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Avocado & Egg")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Avocado and Egg sandwich")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 1/2 avocado")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 boiled or scrambled egg")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Salt and pepper to taste")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 teaspoon garlic powder")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- Place the sliced avocado in a bowl.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Add the boiled or scrambled egg on top.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Season with salt, pepper, and chili flakes for an extra kick.")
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

struct AvocadoView_Previews: PreviewProvider {
    static var previews: some View {
        AvocadoView()
    }
}
