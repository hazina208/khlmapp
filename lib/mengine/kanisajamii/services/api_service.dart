import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../models/picture.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:80/kanisahalisi_host/kanisajamii'; // Update with Render URL

  static Future<List<Picture>> getPictures() async {
    final response = await http.get(Uri.parse('$baseUrl/read.php'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Picture.fromJson(json)).toList();
    }
    throw Exception('Failed to load pictures');
  }

  static Future<bool> createPicture(String title, String description, XFile imageFile) async {
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/create.php'));
    request.fields['title'] = title;
    request.fields['description'] = description;
    request.files.add(await http.MultipartFile.fromPath('image', imageFile.path));

    final response = await request.send();
    return response.statusCode == 200;
  }

  static Future<bool> updatePicture(int id, String title, String description, XFile? imageFile) async {
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/update.php'));
    request.fields['id'] = id.toString();
    request.fields['title'] = title;
    request.fields['description'] = description;
    if (imageFile != null) {
      request.files.add(await http.MultipartFile.fromPath('image', imageFile.path));
    }

    final response = await request.send();
    return response.statusCode == 200;
  }

  static Future<bool> deletePicture(int id) async {
    final response = await http.post(Uri.parse('$baseUrl/delete.php'), body: {'id': id.toString()});
    return response.statusCode == 200;
  }
}