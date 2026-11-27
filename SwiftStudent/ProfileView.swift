//
//  ProfileView.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 06/02/2025.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                VStack(alignment: .leading, spacing: 16) {
                    Text("Account Details")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.top)
                    
                    // Email
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundColor(.blue)
                            .font(.title2)
                        Text("Email: user@mail.com")
                            .font(.body)
                            .foregroundColor(.primary)
                    }
                    
                    // Telefon
                    HStack {
                        Image(systemName: "phone.fill")
                            .foregroundColor(.blue)
                            .font(.title2)
                        Text("Phone: +44 000 000 000")
                            .font(.body)
                            .foregroundColor(.primary)
                    }
                    
                    // Lokalizacja
                    HStack {
                        Image(systemName: "map.fill")
                            .foregroundColor(.blue)
                            .font(.title2)
                        Text("Location: Warsaw, Poland")
                            .font(.body)
                            .foregroundColor(.primary)
                    }
                }
                .padding(.horizontal, 16.0)
                .padding()
                .background(Color.white)
                .cornerRadius(24)
                .shadow(radius: 4)
                .contextMenu {
                    Button("Edit Account") {
                    print("Option edit")
                    }
                }
                
                VStack(alignment: .leading, spacing: 16 ) {
                    Button(action: {
                        print("Log Out tapped")
                    }) {
                        HStack {
                            Image(systemName: "arrow.right.circle.fill")
                                .foregroundColor(.blue)
                                .font(.title2)
                            Text("Log Out")
                                .font(.body)
                                .foregroundColor(.primary)
                        }
                    }
                }
                .padding()
                .padding(.horizontal, 86.0)
                .background(Color.white)
                .cornerRadius(20)
                .shadow(radius: 5)
            }
            .padding()
        }
        .navigationBarTitle("Profile", displayMode: .inline)
    }
}

#Preview {
    ProfileView()
}
