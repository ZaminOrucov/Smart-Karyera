import SwiftUI

struct ContentView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isSecure: Bool = true
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Gradient background
                LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.8), Color.white.opacity(0.8)]),
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
                .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    
                    // App title
                    Text("Welcome Back")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    // Input fields
                    VStack(spacing: 20) {
                        
                        // Email
                        TextField("Email", text: $email)
                            .padding()
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(10)
                            .foregroundColor(.white)
                            .autocapitalization(.none)
                            .keyboardType(.emailAddress)
                        
                        // Password
                        if isSecure {
                            SecureField("Password", text: $password)
                                .padding()
                                .background(Color.white.opacity(0.2))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                        } else {
                            TextField("Password", text: $password)
                                .padding()
                                .background(Color.white.opacity(0.2))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                        }
                        
                        // Toggle secure text
                        Button(action: {
                            isSecure.toggle()
                        }) {
                            Text(isSecure ? "Show Password" : "Hide Password")
                                .font(.caption)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                        }
                    }
                    .padding(.horizontal, 30)
                    
                    // Login button
                    NavigationLink(destination: SwiftUIMain()){
                        Text("Login")
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(radius: 5)
                    }
                    .padding(.horizontal, 30)
                    //                Button(action: {
                    //                    // Login action
                    //                }) {
                    //                    Text("Login")
                    //                        .fontWeight(.bold)
                    //                        .foregroundColor(.blue)
                    //                        .frame(maxWidth: .infinity)
                    //                        .padding()
                    //                        .background(Color.white)
                    //                        .cornerRadius(10)
                    //                        .shadow(radius: 5)
                    //                }
                    //                .padding(.horizontal, 30)
                    
                    // Signup link
                    HStack {
                        Text("Don't have an account?")
                            .foregroundColor(.white)
                        Button("Sign Up") {
                            // Navigate to sign up
                        }
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                    }
                    
                }
            }
        }
    }
}


#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
