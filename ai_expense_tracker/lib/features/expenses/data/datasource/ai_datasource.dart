import 'package:dio/dio.dart';

class AiDataSource {

  final Dio dio = Dio();

  final String apiKey = "AIzaSyB7yqr_eMMCrlReD809rp3MQUfAKnJP84U";

  Future<String> categorizeExpense(String text) async {

    final response = await dio.post(
       "https://generativelanguage.googleapis.com/v1/models/gemini-1.5-flash:generateContent",
      data: {
        "contents": [
          {
            "parts": [
              {
                "text":
                    "Categorize this expense into one word (Food, Transport, Shopping, Other): $text"
              }
            ]
          }
        ]
      },
    );

    final result =
        response.data["candidates"][0]["content"]["parts"][0]["text"];

    return result;
  }
}