import Foundation

protocol RecipeRepositoryProtocol {
    func getRecipes() async throws -> [Recipe]
}
