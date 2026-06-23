import Foundation

enum APIEndPoint{
    
    case users
    
    var path :String{
        switch self{
        case .users: "https://jsonplaceholder.typicode.com/users"
        }
    }
}
