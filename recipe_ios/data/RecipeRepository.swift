import Foundation

class LocalRecipeRepository: RecipeRepositoryProtocol {
    func getRecipes() async throws -> [Recipe] {
        // Simulamos un delay de red/DB
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        return [
            Recipe(id: "1", name: "Salteña Boliviana", description: "Empanada jugosa tradicional.", ingredients: ["Harina", "Carne de res", "Ají panca", "Gelatina"], steps: ["Preparar el jigote", "Hacer la masa", "Hornear a fuego alto"], imageURL: nil),
            Recipe(id: "2", name: "Piqué Macho", description: "Plato bandera de Cochabamba.", ingredients: ["Carne de res", "Salchicha", "Papa frita", "Locoto"], steps: ["Picar todo", "Freír papas y carne", "Mezclar con amor"], imageURL: nil)
        ]
    }
}
