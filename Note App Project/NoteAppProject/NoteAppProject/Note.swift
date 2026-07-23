//
//  Note.swift
//  NoteAppProject
//
//  Created by Abdulla on 06/11/2025.
//
import Foundation
import FirebaseFirestore

struct Note: Identifiable, Encodable, Decodable {
    
    @DocumentID var id: String?
    var Title: String
    var Comment: String
    var Poster: String
    
}

struct Profile: Identifiable, Encodable, Decodable {
    @DocumentID var id: String?
    var uid: String
    var Email: String
    
}


