//
//  TaskAppApp.swift
//  TaskApp
//
//  Created by Utsav Hitendrabhai Pandya on 10/11/25.
//

import SwiftUI

let defaultFont = "Roboto-Regular"


@main
struct TaskAppApp: App {
    
    
    
    var body: some Scene {
        WindowGroup {
            Login2()
                .font(.custom(defaultFont, size: 14))
                .foregroundStyle(Color.white)
        }
    }
}
