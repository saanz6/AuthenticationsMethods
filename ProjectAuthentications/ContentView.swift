//
//  ContentView.swift
//  ProjectAuthentications
//
//  Created by Saanz on 11.12.2026.
//

import SwiftUI
import FirebaseCore
import FirebaseAuth

struct ContentView: View {

    @State private var isAuthenticated: Bool = false
    @State private var authHandle: AuthStateDidChangeListenerHandle?
    var body: some View {
        VStack(alignment: .center) {
            Text("Авторизация")
                .font(.title)
                .padding(.top, 15)
            
            if isAuthenticated {
                HomeView()
            } else {
                LoginView()
            }
            
            
        } .onAppear(perform: checkAuthState)
            .onDisappear(perform: removeAuthState)
        .padding()
    }
    
    
    func checkAuthState() {
        guard authHandle == nil else {
            return }
        authHandle = Auth.auth().addStateDidChangeListener { auth, user in
            if let user {
                print("Пользователь авторизован")
                print(user.uid)
                isAuthenticated = true
            } else {
                print("Пользователь не авторизован")
                isAuthenticated = false
            }
        }
    }
    func removeAuthState() {
        if let authHandle {
            Auth.auth().removeStateDidChangeListener(authHandle)
            self.authHandle = nil
        }
    }
}



#Preview {
    ContentView()
}
