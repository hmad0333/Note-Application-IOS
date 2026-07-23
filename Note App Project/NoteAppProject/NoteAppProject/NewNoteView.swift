//
//  NewNoteView.swift
//  NoteAppProject
//
//  Created by Abdulla on 08/11/2025.
//

import SwiftUI
import FirebaseFirestore

struct NewNoteView: View {
    
    @State private var myNote = Note(Title: "", Comment: "", Poster: "")
    var db = Firestore.firestore().collection("Notes")
    @Environment(\.dismiss) var dismiss
    
    var body: some View {

        
        Form {
            TextField("Title: ", text: $myNote.Title)
            TextField("Comment: ", text: $myNote.Comment)
            TextField("Poster: ", text: $myNote.Poster)
        }
        .padding()
        
        Button("Save") {
            saveNewNote()
            dismiss()
        }
        .frame(width:200, height: 30)
        .background(.blue)
        .foregroundStyle(.white)
        
        Spacer()

    }
    
    // ------ FUNCTIONS ------//
    func saveNewNote() {
       
        do {
            try db.document().setData(from: myNote)  // Note saved in Firebase
            print("Car successfully added to Firebase")
        }catch {
            print("Error adding new car to Firebase")
        }
        
    }
    
}

#Preview {
    NewNoteView()
}

