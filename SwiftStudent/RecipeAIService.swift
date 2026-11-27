import Foundation

class TastyAPIService {
    // Podaj swój klucz z RapidAPI (Tasty API): https://rapidapi.com/apidojo/api/tasty
    private let apiKey = "YOUR_RAPIDAPI_KEY"
    private let apiHost = "tasty.p.rapidapi.com"
    private let apiUrl = "https://tasty.p.rapidapi.com/recipes/list"
    
    func fetchRecipe(for ingredients: String, completion: @escaping (String?) -> Void) {
        guard apiKey != "YOUR_RAPIDAPI_KEY" else {
            completion("Please configure your RapidAPI key in RecipeAIService.swift")
            return
        }

        let query = ingredients.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let urlString = "\(apiUrl)?q=\(query)&from=0&size=1"
        
        guard let url = URL(string: urlString) else {
            completion("Fail URL.")
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue(apiKey, forHTTPHeaderField: "X-RapidAPI-Key")
        request.addValue(apiHost, forHTTPHeaderField: "X-RapidAPI-Host")
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Error internet: \(error.localizedDescription)")
                completion("Error internet: \(error.localizedDescription)")
                return
            }
            
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
                print("Error Server: \(httpResponse.statusCode)")
                completion("Error Server: \(httpResponse.statusCode)")
                return
            }
            
            guard let data = data else {
                completion("No data in response.")
                return
            }
            
            do {
                let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
                
                if let results = json?["results"] as? [[String: Any]], let firstRecipe = results.first {
                    let title = firstRecipe["name"] as? String ?? "No title"
                    let instructions = (firstRecipe["instructions"] as? [[String: Any]])?
                        .compactMap { $0["display_text"] as? String }
                        .joined(separator: "\n") ?? "No instructions"
                    
                    let recipeText = "Przepis: \(title)\n\nInstrukcje:\n\(instructions)"
                    completion(recipeText)
                } else {
                    completion("No recipe found.")
                }
            } catch {
                print("Parse error JSON: \(error.localizedDescription)")
                completion("Parse error JSON: \(error.localizedDescription)")
            }
        }
        
        task.resume()
    }
}
