//
//  LoginView.swift
//  ProjectAuthentications
//
//  Created by Sanzhar on 17.12.2026.
//

import SwiftUI
import FirebaseCore
import FirebaseAuth

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var status: String = ""
    var body: some View {
        VStack {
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
                    forgotPassword(email: email)
                } label: {
                    Text("Забыл пароль?")
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, maxHeight: 50)
                        .background(Color.blue)
                        .cornerRadius(35)
                }
            }
            Text(status)
        }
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
    func forgotPassword(email: String) {
        Auth.auth().sendPasswordReset(withEmail: email) { error in
            if let error {
                status = error.localizedDescription
            } else {
                status = "Письмо для сброса пароля отправлено на \(email)"
            }
        }
    }
}

#Preview {
    LoginView()
}
