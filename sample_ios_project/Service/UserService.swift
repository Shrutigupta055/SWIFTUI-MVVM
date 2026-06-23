import Foundation

final class UserService :UserServiceProtocol{
    
    private let aPIClient: APIClientProtocol
    
    init(aPIClient: APIClientProtocol) {
        self.aPIClient = aPIClient
    }
    
    func fetchUsers() async throws -> [Users] {
        return try await aPIClient.request(endPoint: APIEndPoint.users)
    }
}
