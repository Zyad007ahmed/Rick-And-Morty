import 'package:dio/dio.dart';

class QuoteWebServices {
  late Dio dio;

  QuoteWebServices(){
    BaseOptions options = BaseOptions(
      baseUrl: "https://lucifer-quotes.vercel.app/api/",
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 20), //20 seconds
      receiveTimeout: const Duration(seconds: 20), //20 seconds
    );
    dio = Dio(options);
  }

  Future<String> getRandomQuote() async{
    try {
      Response response = await dio.get('quotes');
      return response.data[0]['quote'];
    } catch (e) {
      print(e.toString());
      return "An error occurred while fetching the quote.";
    }
  }
}