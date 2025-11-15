//
//  ContentView.swift
//  TaskApp
//
//  Created by Utsav Hitendrabhai Pandya on 10/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var email : String = ""
    @State private var password : String = ""
    @State private var showAlert : Bool = false
    @State private var message : String = ""
    
    var body : some View {
        
        VStack {
            
            Text("Agent Login").bold().font(.title)
            
            
            Text("Hey, Enter your details to get sign in to your account").font(.subheadline).padding().multilineTextAlignment(.center)
            
            HStack {
                TextField("Email", text: $email)
                    .padding()
                    .textFieldStyle(.plain)
                    .keyboardType(.emailAddress)
                    .textContentType(UITextContentType.emailAddress)
                    .textInputAutocapitalization(.never)
                
                Image(systemName: "checkmark.square").padding().tint(.gray)

                
            }.background(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(lineWidth: 1)
                    .fill(.gray)
            )
                        
            
            
            
            HStack {
                SecureField("Password", text: $password)
                    .textFieldStyle(.plain)
                    .padding()
                
                Image(systemName: "checkmark.square").padding().tint(.gray)

                
            }.background(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(lineWidth: 1)
                    .fill(.gray)
            )
            
            HStack {
                
                Button("Sign In Bro") {
                    // Show Alert..
                    
                    
                    if false {
                        message = "You have been signed in..."
                        showAlert = true
                    } else {
                        message = "Sign in Failed..."
                        showAlert = true
                    }
                    
                }
                
                Spacer()
                
                Button ("Forgot Password?") {
                    password = "12345 is your password, Grow up!!!"
                    print("Bro you again forgot password? Shit, Shame on you!")
                }
                
            }.padding()
                
            
            
        }.padding()
            .alert("Title", isPresented: $showAlert, actions: {}, message: {
                Text(message)
            })
        
        
        
    }


}
//
//#Preview {
//    ContentView()
//}
