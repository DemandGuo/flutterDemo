class AuthApi {
  Future<Map<String, dynamic>> login(String phone, String code) async {
    // Simulate network request
    await Future.delayed(const Duration(seconds: 1));
    return {
      'id': '12345',
      'name': 'Demo User',
    };
  }
}
