//
//  NoteAppProjectApp.swift
//  NoteAppProject
//
//  Created by Abdulla on 30/10/2025.
//

import SwiftUI
import FirebaseCore

@main
struct NoteAppProjectApp: App {
    init(){
        FirebaseApp.configure()
    }
    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
