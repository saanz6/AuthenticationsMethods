//
//  HomeView.swift
//  ProjectAuthentications
//
//  Created by Sanzhar on 17.12.2026.
//

import SwiftUI
import FirebaseCore
import FirebaseAuth

struct HomeView: View {
    @State private var status: String = ""
    
    var body: some View {
        VStack{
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
    
}

#Preview {
    HomeView()
}
