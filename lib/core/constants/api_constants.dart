part of core;

class ApiConstants {
  const ApiConstants._();

  static const String domain = "https://backend.balconyapp.net";
  // static const String domain = "https://backend.balcony.moltaqadev.com";
  static const String apiBaseUrl = "$domain/client-api/v1/";

  static String addBaseUrl(String url) => "$domain/$url";

  static const String apiKey =
      "eyJpdiI6IjF3cUZNaEs1NVh3RUZNdlVJTDk3Y2c9PSIsInZhbHVlIjoiQzlndGhNSUVZeTRVUmwvZnR3WGZuaDNaTUxObVZ6RXBNbmFITkRKWUtsTDFXUUIrQkkxMzkvWG9KTDc1K2Z0NiIsIm1hYyI6IjNkNWVlYWI5NjBmMGYxZWU5YzIzYWQzZjk1YjRjMDA3NWFhMDVkMmU3NmExM2ExYzBmM2ExYzNhNmEwOTU4N2IiLCJ0YWciOiIifQ==";
}
