protocol UserServiceProtocol{
    func fetchUsers() async throws -> [Users]
}
