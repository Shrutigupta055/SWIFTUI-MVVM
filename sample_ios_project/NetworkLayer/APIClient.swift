import Foundation

protocol APIClientProtocol {
    func request<T:Decodable>(endPoint:APIEndPoint) async throws -> T
}

final class APIClient: APIClientProtocol {
    func request<T>(endPoint: APIEndPoint) async throws -> T where T : Decodable {
        guard let url = URL(string:endPoint.path) else{
            throw  NetworkError.InvalidURL
        }
        
        let (data,response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse,response.statusCode == 200 else{
            throw NetworkError.ServerError
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        }catch{
            throw NetworkError.DecodingError
        }
    }
}
