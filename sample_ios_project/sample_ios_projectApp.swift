//
//  sample_ios_projectApp.swift
//  sample_ios_project
//
//  Created by Shruti Gupta on 16/06/26.
//

import SwiftUI

@main
struct sample_ios_projectApp: App {
    
   private var viewModel: UserListViewModel
    
    init() {

        let apiClient = APIClient()

        let service = UserService(
            aPIClient: apiClient
        )

        self.viewModel = UserListViewModel(
            userService: service
        )
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: viewModel)
        }
    }
}
