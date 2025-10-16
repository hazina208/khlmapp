import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../models/video.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:80/kanisahalisi_host/habarijema'; // Update with Render URL

  static Future<List<Video>> getVideos() async {
    final response = await http.get(Uri.parse('$baseUrl/read_video.php'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Video.fromJson(json)).toList();
    }
    throw Exception('Failed to load videos');
  }

  static Future<bool> createVideo(String title, String description, XFile videoFile) async {
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/create_video.php'));
    request.fields['title'] = title;
    request.fields['description'] = description;
    request.files.add(await http.MultipartFile.fromPath('video', videoFile.path));

    final response = await request.send();
    return response.statusCode == 200;
  }

  static Future<bool> updateVideo(int id, String title, String description, XFile? videoFile) async {
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/update_video.php'));
    request.fields['id'] = id.toString();
    request.fields['title'] = title;
    request.fields['description'] = description;
    if (videoFile != null) {
      request.files.add(await http.MultipartFile.fromPath('video', videoFile.path));
    }

    final response = await request.send();
    return response.statusCode == 200;
  }

  static Future<bool> deleteVideo(int id) async {
    final response = await http.post(Uri.parse('$baseUrl/delete_video.php'), body: {'id': id.toString()});
    return response.statusCode == 200;
  }
}