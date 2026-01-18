import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.100.36:5000/predict";

  static Future<double> sendImage(File image) async {
    var request = http.MultipartRequest("POST", Uri.parse(baseUrl));
    request.files.add(await http.MultipartFile.fromPath("image", image.path));

    final response = await request.send();

    if (response.statusCode != 200) {
      throw Exception("Erreur serveur");
    }

    final responseBody = await response.stream.bytesToString();
    final data = jsonDecode(responseBody);

    // ⚠️ Assure-toi que Flask renvoie {"prediction": [[0.23]]}
    return (data["prediction"][0][0] as num).toDouble();
  }
}
