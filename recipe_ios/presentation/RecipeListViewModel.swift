import Foundation
import SwiftUI
import Combine

@MainActor
class RecipeListViewModel: ObservableObject {
    @Published var recipes: [Recipe] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let getRecipesUseCase: GetRecipesUseCase
    
    init(getRecipesUseCase: GetRecipesUseCase) {
        self.getRecipesUseCase = getRecipesUseCase
    }
    
    func fetchRecipes() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            self.recipes = try await getRecipesUseCase.execute()
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
}
