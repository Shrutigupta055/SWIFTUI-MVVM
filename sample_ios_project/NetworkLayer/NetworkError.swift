import Foundation

enum NetworkError:Error{
    case InvalidURL
    case DecodingError
    case ServerError
}
