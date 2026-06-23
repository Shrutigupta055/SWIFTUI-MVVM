
import SwiftUI

struct ContentView: View {
    
    @StateObject var viewModel :UserListViewModel
    
    init(viewModel: UserListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    var body: some View {
        NavigationView{
            List(viewModel.users){ user in
                VStack(alignment: .leading) {
                    Text(user.name ?? "")
                    Text(user.email ?? "")
                }
            }
            .navigationTitle("Users")
            .task {
                await viewModel.fetctUser()
            }
        }
    }
}

#Preview {
    ContentView(viewModel: UserListViewModel(userService: UserService(aPIClient: APIClient())))
}
