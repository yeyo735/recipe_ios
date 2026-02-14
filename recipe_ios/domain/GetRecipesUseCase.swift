import Foundation

class GetRecipesUseCase {
    private let repository: RecipeRepositoryProtocol
    
    init(repository: RecipeRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [Recipe] {
        return try await repository.getRecipes()
    }
}
