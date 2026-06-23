import Foundation
@testable import sample_ios_project

final class MocksUserService:UserServiceProtocol{
   
    var user: [Users] = []
    var shouldThrowError = false
    
    
    func fetchUsers() async throws -> [Users] {
        if shouldThrowError {
            throw NetworkError.ServerError
        }
        
        return user
    }
    
}

