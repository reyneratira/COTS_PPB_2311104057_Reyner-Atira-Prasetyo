class AppConstants {
  static const String baseUrl =
      "https://rpblbedyqmnzpowbumzd.supabase.co/rest/v1";

  static const String supabaseAnonKey =
      "eyJhbGciOiJlUzI1NilsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZil6InJwYmxiZWR5cW1uenBvd2J1bXpkliwicm9sZSI6lmFub24iLCJpYXQiOjE3NTgxMjcxMjYslmV4cCI6MjA3MzcwMzEyNn0.QaMJlyqhZcPorbFUplmZAynz3o210xDfq_exf2wUrTs";

  static const Map<String, String> headers = {
    "apikey": supabaseAnonKey,
    "Authorization": "Bearer $supabaseAnonKey",
    "Content-Type": "application/json",
    "Prefer": "return=representation", // return data setelah insert/update
  };
}
