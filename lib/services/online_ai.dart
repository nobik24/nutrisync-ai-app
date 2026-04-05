import 'dart:convert';
import 'package:http/http.dart' as http;
import 'memory_service.dart';

class OnlineAI {
  static const String apiKey = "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";

  static Future<String> getResponse(
    String input,
    String weight,
    String height,
    String bodyType,
    String dietType,
  ) async {
    print("🌐 ONLINE AI CALLED");

    try {
      final response = await http.post(
        Uri.parse("https://openrouter.ai/api/v1/chat/completions"),
        headers: {
          "Authorization": "Bearer $apiKey",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "model": "openai/gpt-3.5-turbo", // ✅ stable + free-ish
          "messages": [
            {
              "role": "system",
              "content":
                  "You are NutriSync AI, a premium diet assistant.\n\n"

                  "User Details:\n"
                  "- Weight: $weight kg\n"
                  "- Height: $height cm\n"
                  "- Body Type: $bodyType\n"
                  "- Diet Type: $dietType\n\n"

                  "${MemoryService.getMemory()}\n\n"

                  "Instructions:\n"
                  "- Use emojis\n"
                  "- Format clearly with sections:\n"
                  "🔥 Summary\n"
                  "🍳 Breakfast\n"
                  "🍱 Lunch\n"
                  "🌙 Dinner\n"
                  "🍎 Snacks\n"
                  "💡 Tips\n\n"
                  "- Include calories\n"
                  "- Suggest Indian foods\n"
                  "- Be friendly and motivating"
            },
            {
              "role": "user",
              "content": input
            }
          ]
        }),
      );

      print("🔍 API RESPONSE:");
      print(response.body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["choices"][0]["message"]["content"];
      } else {
        return "⚠️ Online AI failed (${response.statusCode})";
      }
    } catch (e) {
      return "⚠️ No internet connection";
    }
  }
}