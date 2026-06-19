class TokenHolder {
  static String? token;

  static Future<String?> getToken() async {
    // In a real app, retrieve token from secure storage.
    // Here we simply return the in‑memory token.
    return token;
  }
}