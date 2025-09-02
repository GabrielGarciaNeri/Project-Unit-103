//
//  ObservableObject.swift
//  Project Unit 103
//
//  Created by Jr . on 8/29/25.
//

import SwiftUI

//Model -> Observable Object
class UserModel: ObservableObject {
    @Published var name: String = "Gabriel Garcia"
    @Published var age: Int = 26
}
struct MainView: View {
    
    @StateObject private var userModel = UserModel()
    
    var body: some View {
        // call the views
        ProfileView(user: userModel)
        EditProfileView(user: userModel)
    }
}


// Parent view -> ProfileView
struct ProfileView: View {
    @ObservedObject var user: UserModel
    var body: some View {
        VStack {
            Text("Name: \(user.name)")
            Text("Age: \(user.age)")
            
        }
        .padding()
        .background(Color.gray.opacity(0.2))
    }
}


// ChildView -> EditProfileView
struct EditProfileView: View {
    
    @ObservedObject var user: UserModel
    
    var body: some View {
        VStack {
            Text("Edit Profile")
            .font(.headline)
            
            TextField("Enter your name", text: $user.name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            Stepper("Age: \(user.age)", value: $user.age, in:0...100)
                .padding()
        }
    }
}

#Preview {
    MainView()
}
