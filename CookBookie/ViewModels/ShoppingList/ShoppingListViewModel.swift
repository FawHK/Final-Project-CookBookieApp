//
//  ShoppingListViewModel.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 12.11.24.
//

import Foundation
import FirebaseFirestore

class ShoppingListViewModel: ObservableObject {
    
    // MARK: - Propeties
    
    static let shared = ShoppingListViewModel()
    
    @Published var lists: [FireList] = []
    @Published var selectedIngredients: [String: Bool] = [:]
    @Published var errorMessage: String?
    
    private var listener: ListenerRegistration?
    
    
    
    // MARK: - init
    
    init() {
        fetchLists()
    }
    
    
    // MARK: - Functions
    func clearData() {
        lists.removeAll()
        selectedIngredients.removeAll()
        listener?.remove()
    }
    
    func isListAdded(_ recipe: Recipe) -> Bool {
        lists.contains { $0.title == recipe.title }
    }
    
    func setList(_ recipe: Recipe) {
        if isListAdded(recipe) {
            deleteList(with: String(recipe.id))
        } else {
            addList(recipe)
        }
    }
    
    private func addList(_ recipe: Recipe) {
        guard let userId = FirebaseManager.shared.userId else { return }
        guard let ingredients = recipe.extendedIngredients else { return }
        
        let document = FireList(userId: userId, title: recipe.title, ingredients: ingredients, addedOn: Date())
        do {
            let docRef = try FirebaseManager.shared.database.collection("Lists").addDocument(from: document)
            
            var newList = document
            newList.id = docRef.documentID
            lists.append(newList)
            
        } catch let error {
            self.errorMessage = "Failed to add List"
            print(error)
        }
    }
    
    private func deleteList(with id: String?) {
        guard let docId = id else { return }
        
        FirebaseManager.shared.database.collection("Lists").document(docId).delete() { error in
            if let error {
                self.errorMessage = "List could not be deleted"
                print("List could not be deleted", error)
                
            } else {
                if let removeList = self.lists.firstIndex(where: { $0.id == id }) {
                    self.lists.remove(at: removeList)
                }
            }
        }
    }
    
    /*private*/ func fetchLists() {
        guard let userId = FirebaseManager.shared.userId else { return }

        listener =  FirebaseManager.shared.database.collection("Lists")
            .whereField("userId", isEqualTo: userId)
            .order(by: "addedOn", descending: false)
            .addSnapshotListener { querySnapshot, error in
                if let error {
                    self.errorMessage = "Loading lists from Database failed, please try again later"
                    print(error)
                    return
                }
                
                guard let documents = querySnapshot?.documents else {
                    print("Error loading Lists")
                    return
                }
                
                self.lists = documents.compactMap {
                    try? $0.data(as: FireList.self)
                }
            }
    }
    
    func deleteAllLists() {
        guard let userId = FirebaseManager.shared.userId else { return }
        
        FirebaseManager.shared.database.collection("Lists")
            .whereField("userId", isEqualTo: userId).getDocuments { querySnapshot, error in
                if error != nil {
                    self.errorMessage = "Your Lists could be deleted"
                    print("Your Lists could be deleted")
                    return
                }
                
                guard let documents = querySnapshot?.documents else { return }
                
                for document in documents {
                    document.reference.delete() { error in
                        if error != nil {
                            self.errorMessage = "Deleting Failed"
                        } else {
                            print("Lists deleted successfully")
                        }
                    }
                }
            }
    }
    
    // MARK: - List Selection & Deleting
    
    func toggleSelection(for list: FireList) {
        let listId = list.id ?? ""
        if selectedIngredients[listId] == true {
            selectedIngredients[listId] = false
        } else {
            selectedIngredients[listId] = true
        }
    }
    
    func isListSelected(_ list: FireList) -> Bool {
        selectedIngredients[list.id ?? ""] ?? false
    }
    
    func deleteSelectedList() {
        let selectedList = lists.filter { list in
            let listId = list.id ?? ""
            return selectedIngredients[listId] == true
        }
        
        for list in selectedList {
            if let listId = list.id {
                deleteList(with: listId)
            }
            if let removeList = self.lists.firstIndex(where: { $0.id == list.id }) {
                lists.remove(at: removeList)
            }
        }
    }
    
    // MARK: - Ingredient Selection
    
    func toggleIngredientSelection(for ingredient: ExtendedIngredient) {
        let ingredientId = String(ingredient.id)
        if selectedIngredients[ingredientId] == true {
            selectedIngredients[ingredientId] = false
        } else {
            selectedIngredients[ingredientId] = true
        }
    }
    
    
    func isIngredientSelected(_ ingredient: ExtendedIngredient) -> Bool {
        let ingredientId = String(ingredient.id)
        return selectedIngredients[ingredientId] ?? false
    }
}
