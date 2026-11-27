import SwiftUI

struct OnboardingView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    @State private var isVisible = false
    var body: some View {
        NavigationStack {
            TabView {
                // Pierwsza strona
                VStack(spacing: 16) {
                    Image("Ilustration")
                        .resizable()
                        .symbolEffect(.wiggle.forward.byLayer, options: .nonRepeating)
                        .scaledToFit()
                        .frame(width: 300, height: 300)
                        .foregroundColor(.blue)
                        .padding(.bottom, -24)
                    VStack {
                        Text("Hello!")
                            .font(.title)
                            .fontWeight(.semibold)
                            .padding(.bottom, -12)
                        Text("Enjoy using the app!")
                            .font(.title2)
                            .fontWeight(.regular)
                            .multilineTextAlignment(.center)
                            .frame(width: 300.0)
                            .padding(.bottom, -8.0)
                        Button {
                            hasSeenOnboarding = true
                            dismiss()
                        } label: {
                            Text("Get started")
                                .font(.title2)
                                .bold()
                                .foregroundColor(.white)
                                .padding()
                                .frame(width: 240.0)
                                .background(Color.blue)
                                .cornerRadius(16)
                                .opacity(isVisible ? 1 : 0)
                                .offset(y: isVisible ? 0 : 40)
                                .onAppear {
                                withAnimation(.easeOut(duration: 1.0)) {
                                    isVisible = true
                                    }
                            }
                        }
                        .padding(.top, 8)
                    }
                    .opacity(isVisible ? 1 : 0)
                    .offset(y: isVisible ? 0 : 40)
                    .onAppear {
                    withAnimation(.easeOut(duration: 1.0)) {
                        isVisible = true
                        }
                }
                }
                .padding()
                .tag(1)
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
                    }
    }
}

#Preview {
    OnboardingView()
}
