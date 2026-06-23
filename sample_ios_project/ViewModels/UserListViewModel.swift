import Foundation
import Combine

@MainActor
final class UserListViewModel: ObservableObject {
    
    @Published var users: [Users] = []
    @Published var isLoading = false
    @Published var errorMessage = ""
    
    private let userService: UserServiceProtocol
    
    init(userService: UserServiceProtocol){
        self.userService = userService
    }
    
    func fetctUser()async {
        
        isLoading = true
        
        defer{
            isLoading = false
        }
        
        do{
            users = try await userService.fetchUsers()
        }catch{
            errorMessage = error.localizedDescription
        }
    }
}
