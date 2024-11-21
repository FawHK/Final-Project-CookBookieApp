//
//  UserViewModel.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 18.10.24.
//

import Foundation
import FirebaseAuth


class UserViewModel: ObservableObject {
    
    // MARK: - Properties
    
    @Published var user: FireUser?
    @Published var errorMessage: String?
    
    var userIsLoggedIn: Bool {
        FirebaseManager.shared.auth.currentUser != nil
    }
    
    
    
    // MARK: - Init
    
    init() {
        checkAuth()
    }
    
    
    
    // MARK: - Function
    
    private func checkAuth() {
        guard let user = FirebaseManager.shared.auth.currentUser else { return }
        self.fetchUser(with: user.uid)
    }
    
    func loginAnonymously() {
        FirebaseManager.shared.auth.signInAnonymously { authResult, error in
            if let error {
                self.handleError(error)
                print("Error signing in anonymously", error)
                return
            }
            
            guard let authResult else {
                print("Authintication Failure")
                return
            }
            print("User is signed in anonymously, ID: \(authResult.user.uid)")
            self.createUser(withId: authResult.user.uid, email: nil, name: nil, userName: nil)
        }
    }
    
    func register(email: String, password: String, name: String, userName: String) {
        FirebaseManager.shared.auth.createUser(withEmail: email, password: password) { authResult, error in
            if error != nil {
                self.handleError(AuthErrorCode.emailAlreadyInUse)
                return
            }
            
            guard let authResult, let email = authResult.user.email else { return }
            
            print("User with email '\(email)' is registered with id '\(authResult.user.uid)'")
            self.createUser(withId: authResult.user.uid, email: authResult.user.email, name: name, userName: userName)
        }
    }
    
    func login(email: String, password: String) {
        FirebaseManager.shared.auth.signIn(withEmail: email, password: password) { authResult, error in
            if let error {
                self.handleError(AuthErrorCode.invalidEmail)
                print("Login failed: ", error.localizedDescription)
                return
            }
            guard let authResult, let email = authResult.user.email else { return }
            print("User with email '\(email)' is logged in with id ‘\(authResult.user.uid)'")
            self.fetchUser(with: authResult.user.uid)
            FavouritesViewModel.shared.fetchFavorites()
            ShoppingListViewModel.shared.fetchLists()
        }
    }
    
    func logout() {
        do {
            try FirebaseManager.shared.auth.signOut()
            self.user = nil
            print("USER LOGGED OUT")
            FavouritesViewModel.shared.clearData()
            ShoppingListViewModel.shared.clearData()
        } catch {
            self.handleError(error)
            print(error)
        }
    }
    
    func editUserDetails(withId id: String, name: String, userName: String) {
        FirebaseManager.shared.database.collection("Users").document(id).updateData(["name": name, "userName": userName]) { error in
            if error != nil {
                self.errorMessage = "Details update Failed, please try again later"
                print("Details update Failed")
                return
            }
            print("Details updated")
        }
    }
    
    func deleteUser(with id: String) {
        guard let currentUser = FirebaseManager.shared.auth.currentUser else {
            print("No User")
            return
        }
        FavouritesViewModel.shared.deleteAllFavs()
        ShoppingListViewModel.shared.deleteAllLists()
        
        FirebaseManager.shared.database.collection("Users").document(id).delete() { error in
            if let error {
                self.handleError(error)
            }
            currentUser.delete() { authError in
                if let authError = authError {
                    self.handleError(authError)
                }
                print("User deleted & account reseted")
                self.logout()
            }
        }
    }
    
    private func createUser(withId id: String, email: String?, name: String?, userName: String?) {
        let newUser = FireUser(id: id, email: email, name: name, userName: userName, registeredOn: Date())
        
        do {
            try FirebaseManager.shared.database.collection("Users").document(id).setData(from: newUser)
            self.fetchUser(with: id)
        } catch {
            print("Failed to save user: \(error)")
        }
    }
    
    private func fetchUser(with userId: String) {
        FirebaseManager.shared.database.collection("Users").document(userId).addSnapshotListener { document, error in
            if let error {
                self.errorMessage = error.localizedDescription
                print(error.localizedDescription)
                return
            }
            
            guard let document else { return }
            
            do {
                let user = try document.data(as: FireUser.self)
                self.user = user
            } catch {
                print("Dokument ist kein User")
            }
        }
    }
}


// MARK: - Extension

extension UserViewModel {
    
    private func handleError(_ error: Error) {
        
        switch error {
        case AuthErrorCode.emailAlreadyInUse:
            errorMessage = "Email already exist"
        case AuthErrorCode.weakPassword:
            errorMessage = "The Password is too weak/short"
        case AuthErrorCode.invalidEmail:
            errorMessage = "Invalid email or password, please try again"
        case AuthErrorCode.userNotFound:
            errorMessage = "You have successfully logged out"
        default:
            errorMessage = "Unknown Error occured"
        }
    }
}
