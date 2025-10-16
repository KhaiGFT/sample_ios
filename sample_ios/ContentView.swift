import SwiftUI

struct ContentView: View {
    @State private var username = ""
    @State private var password = ""
    @State private var isLoggedIn = false
    @State private var showAlert = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                TextField("Username", text: $username)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .autocapitalization(.none)
                    .accessibilityIdentifier("login_username")
                
                SecureField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .accessibilityIdentifier("login_password")
                
                Button("Login") {
                    if username == "admin" && password == "admin" {
                        isLoggedIn = true
                    } else {
                        showAlert = true
                    }
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
                .accessibilityIdentifier("button_login")
                
                NavigationLink(destination: WelcomeView(), isActive: $isLoggedIn) {
                    EmptyView()
                }
            }
            .padding()
            .alert("Error", isPresented: $showAlert, actions: {
                Button("OK", role: .cancel) { }
            }, message: {
                Text("Invalid username or password")
            })
        }
    }
}

struct WelcomeView: View {
    var body: some View {
        Text("Welcome Admin!")
            .font(.largeTitle)
            .bold()
            .accessibilityIdentifier("welcom_label")
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
