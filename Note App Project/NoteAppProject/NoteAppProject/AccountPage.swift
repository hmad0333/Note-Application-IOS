//
//  AccountPage.swift
//  NoteAppProject
//
//  Created by Abdulla on 06/11/2025.
//

import SwiftUI
import FirebaseFirestore
import FirebaseAuth

struct AccountPage: View {
    
    @State var email = ""
    @State var password = ""
    @State var errorMessage = ""
    @State var isError = false
    @Binding var isLoggedIn : Bool
    @State var myListener: ListenerRegistration?
    
    let db = Firestore.firestore().collection("Account")
    
    var body: some View {
        
        NavigationView {
            VStack(spacing: 25) {
                
                // 🖼️ Header Image
                Image(systemName: "note.text")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.blue)
                    .padding(.top, 50)
                
                Text("Welcome to NoteDB")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
                
                // ✉️ Email and Password Fields
                VStack(spacing: 15) {
                    TextField("E-mail", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                    
                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)
                }
                .padding(.horizontal, 30)
                
                // 🔘 Sign In Button
                Button {
                    signIn()
                } label: {
                    Text("Sign In")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal, 30)
                
                // 🆕 Sign Up Button
                Button {
                    signUp()
                } label: {
                    Text("Sign Up")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.4))
                        .foregroundColor(.blue)
                        .cornerRadius(12)
                }
                .padding(.horizontal, 30)
                
                Spacer()
            }
            .background(Color(.systemGray6).ignoresSafeArea())
            .alert(isPresented: $isError) {
                Alert(
                    title: Text("Authentication Error"),
                    message: Text(errorMessage),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
    func signIn() {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            
            if let error = error {
               errorMessage = error.localizedDescription
               isError = true
               return
            }
            isLoggedIn = true
        }
        
    }
    
    func signUp() {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            
            if let error = error {
               errorMessage = error.localizedDescription
               isError = true
               return
            }
            
            if let user = result?.user
            {
                let newProfile =
                [
                    "Email": email,
                                
                    "uid": user.uid
                ]
                            
                db.document(user.uid).setData(newProfile) { error in
                    if let error = error
                    {
                        print("Error saving profile: \(error.localizedDescription)")
                    } else
                    {
                        print(" Profile added for \(email)")
                    }
                }
            }
            // here signup successful, let him access the App
            isLoggedIn = true
        }
    }
}
