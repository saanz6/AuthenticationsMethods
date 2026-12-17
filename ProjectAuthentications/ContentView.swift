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
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var status: String = ""
    @State private var isAuthenticated: Bool = false
    @State private var authHandle: AuthStateDidChangeListenerHandle?
    var body: some View {
        VStack(alignment: .center) {
            Text("Авторизация")
                .font(.title)
                .padding(.top, 15)
            
            if isAuthenticated {
                Text("Авторизован")
            } else {
                Text("Не авторизован")
            }
            
            VStack {
                Text("Email")
                    .font(.title2)
                    .padding(.top, 15)
                TextField("", text: $email, prompt: Text("Введите email").foregroundColor(.black.opacity(0.5)))
                    .padding(.leading, 15)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .cornerRadius(35)
                    .overlay {
                        RoundedRectangle(cornerRadius: 35)
                            .stroke(Color.accentColor, lineWidth: 2)
                    }
                
                Text("Пароль")
                    .font(.title2)
                    .padding(.top, 15)
                SecureField("Введите пароль", text: $password, prompt: Text("Введите пароль").foregroundColor(.black.opacity(0.5)))
                    .padding(.leading, 15)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .cornerRadius(35)
                    .overlay {
                        RoundedRectangle(cornerRadius: 35)
                            .stroke(Color.accentColor, lineWidth: 2)
                    }
            }
            
            VStack(spacing: 10) {
                Button {
                    createUser(email: email, password: password)
                } label: {
                    Text("Зарегистрироваться")
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, maxHeight: 50)
                        .background(Color.blue)
                        .cornerRadius(35)
                }
                Button {
                    signIn(email: email, password: password)
                } label: {
                    Text("Войти")
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, maxHeight: 50)
                        .background(Color.blue)
                        .cornerRadius(35)
                }
                Button {
                    signOut()
                } label: {
                    Text("Выйти")
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, maxHeight: 50)
                        .background(Color.blue)
                        .cornerRadius(35)
                }
                Button {
                    getCurrentUser()
                } label: {
                    Text("Информация о текущем пользователе")
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, maxHeight: 50)
                        .background(Color.blue)
                        .cornerRadius(35)
                }
            } .padding(.top, 30)
            
            Text(status)
        } .onAppear(perform: checkAuthState)
            .onDisappear(perform: removeAuthState)
        .padding()
    }
    
    func createUser(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { authResult, error in
            // ...
            if let authResult {
                print(authResult.user.uid)
                status = "Успешно создан пользователь"
            } else if let error {
                status = error.localizedDescription
            }
            
            
        }
    }
    
    func signIn(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { authResult, error in
            if let authResult {
                print(authResult.user.uid)
                status = "Успешно вошел пользователь"
            } else if let error {
                status = error.localizedDescription
            }
            // ...
        }
    }
    func signOut() {
        let firebaseAuth = Auth.auth()
        do {
            try firebaseAuth.signOut()
            print("Пользователь успешно вышел")
            status = "Пользователь успешно вышел"
        } catch let signOutError as NSError {
            print("Error signing out: %@", signOutError)
            status = signOutError.localizedDescription
            
        }
    }
    func getCurrentUser() {
        
        if let user = Auth.auth().currentUser {
            // User is signed in.
            // ...
            print("uid: \(user.uid) email: \(user.email ?? "email отсуствует" )")
            status = "Пользователь присутствует"
        } else {
            print("Нет текущего пользователя")
            status = "Нет текущего пользователя"
        }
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

struct HomeView: View {
    var body: some View {
        Text("Home")
    }
}

#Preview {
    ContentView()
}
