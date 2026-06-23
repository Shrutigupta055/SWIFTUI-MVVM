import XCTest
@testable import sample_ios_project

@MainActor
final class UserListViewModelTestCase: XCTestCase {

    var viewModel: UserListViewModel!
    var mockService :MocksUserService!
    
    override func setUp() {
        super.setUp()
        mockService = MocksUserService()
        viewModel = UserListViewModel(userService: mockService)
        
    }
    
    func test_fetchUser_success()async{
        mockService.user = [Users(id: 1,name: "Shruti",email: "sg@test.com")]
        
        await viewModel.fetctUser()
        
        XCTAssertEqual(viewModel.users.count, 1)
    }

    func test_fetchUser_failure()async{
        mockService.shouldThrowError = true
        
        await viewModel.fetctUser()
        
        XCTAssertNotNil(viewModel.errorMessage)
    }
}

