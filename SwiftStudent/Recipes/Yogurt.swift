//
//  Yogurt.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct YogurtView: View {
    @State private var showNextPage = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack{
            
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image("Yogurt")
                        .resizable()
                        .frame(width: 420, height: 280)
                        .edgesIgnoringSafeArea(.top)
                    VStack(alignment: .leading) {
                        Text("Yogurt & Nuts")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                        Text("Greek Yogurt with Berries & Nuts")
                            .fontWeight(.medium)
                            .font(.system(size: 20))
                            .padding(.bottom, 2)
                        
                        Text("Ingredients:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- 1/2 cup plain Greek yogurt")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1/4 cup mixed berries")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- 1 tablespoon almonds")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                            .padding(.bottom, 2)
                        
                        Text("Instructions:")
                            .fontWeight(.semibold)
                            .font(.system(size: 24))
                        Text("- In a bowl, add Greek yogurt.")
                            .fontWeight(.medium)
                            .font(.system(size: 16))
                        Text("- Top with fresh berries and chopped nuts.")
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

struct YogurtView_Previews: PreviewProvider {
    static var previews: some View {
        YogurtView()
    }
}
