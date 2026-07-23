//
//  UpdateNote.swift
//  NoteAppProject
//
//  Created by Abdulla on 07/11/2025.
//

import SwiftUI
import FirebaseFirestore


struct UpdateNote: View {
    
    @State var eachNote = Note(Title: "", Comment: "", Poster: "")
    
    @State var listNotes: [Note] = []
    @State var selectedNote: Note? = nil
    
    @State var isSaveDisabled = true
    let db = Firestore.firestore().collection("Notes")
    
    //======== Starting Body ==========
    
    var body: some View {
        
        Text("Update Note")
            .font(.largeTitle)
            .fontWeight(.bold)
            .foregroundColor(.blue)
            .padding(.top, 20)
        
        VStack(alignment: .leading, spacing: 12)
        {
            TextField("Enter Title", text: $eachNote.Title)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
                .onChange(of: eachNote.Title) { newValue in
                    if !newValue.isEmpty
                    {
                        findNoteByTitle()
                    } else {
                        listNotes.removeAll()
                    }
                }
            
            TextField("Comment", text: $eachNote.Comment)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
            TextField("Poster", text: $eachNote.Poster)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
        }.padding(.horizontal)
        
        // Here is the result after we found the needed title
        // 🔹 Auto-suggest dropdown (shows only when typing)
        if !eachNote.Title.isEmpty && !listNotes.isEmpty
        {
            Text("Suggestions:")
                .font(.headline)
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            
            List(listNotes) { note in
                VStack(alignment: .leading, spacing: 4) {
                    Text(note.Title)
                        .font(.headline)
                        .foregroundColor(.blue)
                    Text(note.Comment)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text(note.Poster)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding(6)
                .onTapGesture {
                    selectedNote = note
                    eachNote = note
                    listNotes.removeAll()
                    isSaveDisabled = false
                }
            }
            .frame(maxHeight: 220)
        } else if !eachNote.Title.isEmpty && listNotes.isEmpty
        {
                        Text("No matching notes found")
                            .foregroundColor(.gray)
                            .padding()
        }
        
        VStack(spacing: 10)
        {
            Button("Find") {
                if !eachNote.Title.isEmpty {
                    findNoteByTitle()
                }
            }
            .frame(width: 200, height: 44)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Button("Save Changes") {
                updateNote()
            }
            .frame(width: 200, height: 44)
            .background(isSaveDisabled ? Color.gray : Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)
            .disabled(isSaveDisabled)
        }.padding(.top, 5)
        
        Spacer()
    }
    
    //++++++++++ FUNCTIONS ++++++++++++
    
    func updateNote()
    {
        if let id = eachNote.id {
            do {
                try db.document(id).setData(from: eachNote.self)
            }catch {
                print("Error updating the note")
            }
        } else {
            print("Please select a note before saving")
        }
    }
    
    func findNoteByTitle()
    {
        // removing all listnote
        listNotes.removeAll()
        
        // Here I want to find all titles that contain a word not only exact match
        let searchText = eachNote.Title.trimmingCharacters(in: .whitespacesAndNewlines)
                
                if searchText.isEmpty {
                    return
                }
        
        db.whereField("Title", isGreaterThanOrEqualTo: searchText)
          .whereField("Title", isLessThanOrEqualTo: searchText + "\u{f8ff}").getDocuments { snap, error in
            
            if let error = error {
                print("\(error.localizedDescription)")
                return
            }
            
            
              if let snap = snap
              {
                  for document in snap.documents
                  {
                      do
                      {
                          let note = try document.data(as: Note.self)
                          listNotes.append(note)

                      } catch {
                          print("Error decoding note: \(error)")
                      }
                  }
              }
              if !listNotes.isEmpty {
                  isSaveDisabled = false
              } else {
                  print("No notes found with that title.")
              }
              

        }
        
    }
    //++++++++++ END OF FUNCTIONS ++++++++++++
}

#Preview {
    UpdateNote()
    
}
