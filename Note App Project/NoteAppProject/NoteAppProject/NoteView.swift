//
//  NoteView.swift
//  NoteAppProject
//
//  Created by Abdulla on 07/11/2025.
//

import SwiftUI
import FirebaseFirestore

struct NoteView: View {
    
    
    @State var myNote: Note
    var db = Firestore.firestore().collection("Notes")
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // 🖼️ Poster image
                if let myURL = URL(string: myNote.Poster), !myNote.Poster.isEmpty {
                    AsyncImage(url: myURL) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                            .cornerRadius(12)
                            .shadow(radius: 4)
                    } placeholder: {
                        ProgressView()
                    }
                } else {
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 100)
                        .foregroundColor(.gray.opacity(0.4))
                }
                
                // 📝 Editable fields
                VStack(alignment: .leading, spacing: 12) {
                    Text("Title")
                        .font(.headline)
                    TextField("Enter title", text: $myNote.Title)
                        .textFieldStyle(.roundedBorder)
                    
                    Text("Poster URL")
                        .font(.headline)
                    TextField("Enter poster URL", text: $myNote.Poster)
                        .textFieldStyle(.roundedBorder)
                    
                    Text("Comment")
                        .font(.headline)
                    TextEditor(text: $myNote.Comment)
                        .frame(height: 150)
                        .padding(5)
                        .background(Color.white)
                        .cornerRadius(10)
                        .shadow(color: .gray.opacity(0.2), radius: 2)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                Button(action: UpdateNote) {
                    Text("Update Note")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .shadow(radius: 2)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.top, 20)
        }
        .background(Color(.systemGray6).ignoresSafeArea())
        .navigationTitle("Edit Note")
        .navigationBarTitleDisplayMode(.inline)
    }
    func UpdateNote() {
        if let id = myNote.id {
            do {
                try db.document(id).setData(from: myNote.self)
            }catch {
                print("Error updating the note")
            }
        } else {
            print("Note has no ID")
        }
    }
}

#Preview {
    @Previewable @State var eachNote = Note(
        Title: "SwiftUI Study",
        Comment: "This is where I’ll store my exam notes.",
        Poster: "https://picsum.photos/400")
    NoteView(myNote: eachNote)
    
}
