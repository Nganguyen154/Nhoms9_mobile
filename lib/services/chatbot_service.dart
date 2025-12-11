import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatbotService {
  static const String apiKey = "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"; // 🔥 THAY API KEY

  static const String endpoint = "https://openrouter.ai/api/v1/chat/completions";

  static Future<String> sendMessage(String message) async {
    try {
      final response = await http.post(
        Uri.parse(endpoint),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $apiKey",
          "HTTP-Referer": "https://your-app.com",
          "X-Title": "Applamdep Chatbot"
        },
        body: jsonEncode({
          "model": "deepseek/deepseek-chat",  // Model FREE & mạnh
          "messages": [
            {"role": "user", "content": message}
          ],
          "temperature": 0.7
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data["choices"][0]["message"]["content"] ??
            "AI không phản hồi.";
      } else {
        return "API Error ${response.statusCode}: ${response.body}";
      }
    } catch (e) {
      return "Lỗi kết nối: $e";
    }
  }
}
