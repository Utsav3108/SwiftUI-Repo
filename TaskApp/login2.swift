//
//  Login2.swift
//  TaskApp
//
//  Created by Utsav Hitendrabhai Pandya on 15/11/25.
//

import SwiftUI

struct Login2 : View {

    // MARK: States
    @State private var email : String = ""
    @State private var password : String = ""
    
    // MARK: Global Variable
    let tagline : String = "Sign In to access smart personalized travel plans made for you."

    
    
    // MARK: Body
    var body : some View {
        
        ZStack {
            
            // Set background Color
            Color.black.edgesIgnoringSafeArea(.all)
            
            // Screen Begins
            VStack {
                
                Circle().fill(.green).padding(10).frame(width: 100, height: 100)
                
                Text("Welcome Back!")
                    .font(.customSize(30))
                    .foregroundStyle(Color.white).padding(10)
                
                VStack {
                    Text(tagline)
                        .font(.customSize(14)).foregroundStyle(Color.gray)
                        .multilineTextAlignment(.center)
                }.padding(10)
                
                VStack {
                    HStack {
                        Text("Email Address*")
                            .foregroundStyle(Color.white)
                            .multilineTextAlignment(.leading)
                            .padding(.bottom, 4)
                            
                        Spacer()
                    }
                    
                    TextField(
                        "ewew", text: $email,
                        prompt: Text("Enter your email")
                                    .foregroundStyle(Color.gray)
                    )
                    .foregroundStyle(Color.white)
                    .padding(15)
                    .background(
                        RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1)
                    )
                    
                }.padding(.bottom, 20)
                
                VStack {
                    HStack {
                        Text("Password*")
                            .foregroundStyle(Color.white)
                            .multilineTextAlignment(.leading)
                            .padding(.bottom, 4)
                            
                        Spacer()
                    }
                    
                    SecureField(
                        "ewew", text: $email,
                        prompt: Text("Enter your password")
                                    .foregroundStyle(Color.gray)
                    )
                    .foregroundStyle(Color.white)
                    .padding(15)
                    .background(
                        RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1)
                    )
                    
                    
                }.padding(.bottom, 20)
                
                HStack {
                    HStack {
                        Image(systemName: "square")
                            .frame(width: 20, height:20).foregroundStyle(Color.white).padding(.trailing, 2)
                        
                        Button("Remember me") {
                            print("Remember me tapped")
                        }.foregroundStyle(Color.gray)
                        
                    }
                    Spacer()
                    Button("Forgot Password?") {
                        print("Forgot password tapped")
                    }
                }.padding(.bottom, 20)
                
                Button("Sign up", systemImage: "pencil.and.scribble") {
                    print("Sign up tapped")
                }.frame(maxWidth: .infinity, maxHeight: 40)
                    .background(
                        RoundedRectangle(cornerRadius: 20).fill(.yellow)
                    )
                    .foregroundStyle(Color.black)
                    .font(.custom("Roboto-Bold", size: 16)).padding(.bottom, 20)
                
                HStack {
                    Rectangle().frame(maxWidth: .infinity, maxHeight: CGFloat(1))
                        
                        .foregroundStyle(Color.gray)
                    
                    Text("Or continue with")
                        
                        .padding(4)
                    
                    Rectangle().frame(maxWidth: .infinity, maxHeight: CGFloat(1))
                        
                        .foregroundStyle(Color.gray)
                }.padding(.bottom, 20)
                
                HStack {
                    
                    Button("Google", image: .google2) {
                        
                    }
                    .frame(maxWidth: .infinity, maxHeight: 40)
                        .background(RoundedRectangle(cornerRadius: 20).stroke(lineWidth: 1)).foregroundStyle(.gray)
                        
                   
                    
                    Button("Apple", systemImage: "apple.logo") {
                        
                    }.frame(maxWidth: .infinity, maxHeight: 40)
                        .background(
                            RoundedRectangle(cornerRadius: 20).stroke(lineWidth: 1),
                        )
                            .foregroundStyle(.gray)
                            
                    
                }
                
                
                
                
            }.background(Color.clear).padding(20)

            
        }
        
        
        
    }
    
}

#Preview {
    Login2()
}


extension Font {
    
    static func customSize(_ size : Int) -> Font {
        
        return self.custom(defaultFont, size: CGFloat(size))
        
    }
    
}
