//
//  ContentView.swift
//  NoteAppProject
//
//  Created by Abdulla on 30/10/2025.
//

import SwiftUI
import FirebaseFirestore
import FirebaseAuth

struct ContentView: View
{
    
    var db = Firestore.firestore().collection("Notes")
    @State var myListener: ListenerRegistration?
    
    @State var listNotes: [Note] = []
    
    @State var isLoggedIn = false
    @State var showFindview = false
    @State var isNewNote = false
    
    
    var body: some View
    {
        if isLoggedIn
        {
        
         NavigationView {
            VStack {
                // 📋 Notes List
                List {
                    ForEach($listNotes) { $aNote in
                        RowNoteView(oneNote: $aNote)
                            .listRowBackground(Color.white)
                            .listRowSeparator(.hidden)
                            .padding(.vertical, 5)
                    }
                }
                .onAppear {
                    readNotesFromFirebase()
                }
                .listStyle(.plain)
                .background(Color(.systemGray6))
                
                // 🔍 Find Note Button
                Button {
                    showFindview = true
                } label: {
                    Label("Find Note", systemImage: "magnifyingglass")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.3), radius: 2, x: 0, y: 2)
                }
                .padding(.horizontal)
                .sheet(isPresented: $showFindview) {
                    UpdateNote()
                }
                
                
            }
            .background(Color(.systemGray6).ignoresSafeArea())
            .navigationTitle("My Notes")
            .toolbar {
                // Sign Out Button
                ToolbarItem(placement: .topBarLeading) {
                                    Button("Sign Out", role: .destructive) {
                                        signOut()
                                    }
                                    .foregroundColor(.red)
                                }
                // Add New Note
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isNewNote = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                }
            }
            .sheet(isPresented: $isNewNote) {
                NewNoteView()
            }
        }
         
        }
        else
        {
            
            AccountPage(isLoggedIn: $isLoggedIn)
        }
        
    }
    
    
    func readNotesFromFirebase() {
        
        myListener = db.addSnapshotListener({ snap, error in
            
            if let  error = error {
                print("\(error.localizedDescription)")
                return // Stop here there is a problem
            }
            
            if let  snap = snap {
                
                listNotes = snap.documents.compactMap({ oneDoc in
                    try? oneDoc.data(as: Note.self)
                })
                
            }
                 
        })

    }
    
    func signOut() {
        
        if Auth.auth().currentUser != nil {
            do {
                try Auth.auth().signOut()
                isLoggedIn = false
            } catch {
                print("Error Sing out")
            }
        }
    }
    
    func AddButton()
    {
        
    }
}

#Preview {
    ContentView()
}
