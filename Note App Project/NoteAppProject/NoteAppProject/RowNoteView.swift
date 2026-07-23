//
//  RowNoteView.swift
//  NoteAppProject
//
//  Created by Abdulla on 08/11/2025.
//

import SwiftUI
import FirebaseFirestore

struct RowNoteView: View {
    @Binding var oneNote: Note
    var db = Firestore.firestore().collection("Notes")

    var body: some View {
        NavigationLink(destination: NoteView(myNote: oneNote)) {
            VStack(alignment: .leading, spacing: 8) {
                Text(oneNote.Title)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .padding(.vertical, 10)
                    .padding(.horizontal, 15)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 1)
            }
            .padding(.horizontal)
        }
        .swipeActions {
            Button(role: .destructive) {
                deleteNote(aNote: oneNote)
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
    }

    func deleteNote(aNote: Note) {
        guard let noteID = aNote.id else {
            print("The Note doesn't have an ID")
            return
        }
        db.document(noteID).delete { error in
            if let error = error {
                print("Error deleting note: \(error.localizedDescription)")
            } else {
                print("Note deleted successfully")
            }
        }
    }
}

#Preview {
    @Previewable @State var oneNote = Note(Title: "My First Note", Comment: "This is an example comment.", Poster: "")
    RowNoteView(oneNote: $oneNote)
}

