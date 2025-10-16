import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/video.dart';
import 'video_player_screen.dart';
import '../services/api_service.dart';

class HabariJema extends StatefulWidget {
  const HabariJema({super.key});
  @override
  _HabariJemaState createState() => _HabariJemaState();
}

class _HabariJemaState extends State<HabariJema> {
  late Future<List<Video>> futureVideos;
  final ImagePicker _picker = ImagePicker();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  Video? _selectedVideo;
  XFile? _selectedVideoFile;

  @override
  void initState() {
    super.initState();
    futureVideos = ApiService.getVideos();
  }

  Future<void> _refreshVideos() async {
    setState(() {
      futureVideos = ApiService.getVideos();
    });
  }

  void _showAddDialog() {
    _selectedVideo = null;
    _titleController.clear();
    _descController.clear();
    _selectedVideoFile = null;
    _showDialog();
  }

  void _showEditDialog(Video video) {
    _selectedVideo = video;
    _titleController.text = video.title;
    _descController.text = video.description;
    _selectedVideoFile = null;
    _showDialog();
  }

  void _showDialog() {
    showDialog(
      context: context,
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final dialogWidth = screenWidth * 0.85;
        return AlertDialog(
          title: Text(
            _selectedVideo == null ? 'Add Video' : 'Edit Video',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: screenWidth * 0.06,
                ),
          ),
          content: Container(
            width: dialogWidth,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _titleController,
                    decoration: InputDecoration(labelText: 'Title'),
                    style: TextStyle(fontSize: screenWidth * 0.04),
                  ),
                  TextField(
                    controller: _descController,
                    decoration: InputDecoration(labelText: 'Description'),
                    maxLines: 3,
                    style: TextStyle(fontSize: screenWidth * 0.04),
                  ),
                  SizedBox(height: screenWidth * 0.03),
                  ElevatedButton(
                    onPressed: () async {
                      _selectedVideoFile = await _picker.pickVideo(source: ImageSource.gallery);
                      if (_selectedVideoFile != null) setState(() {});
                    },
                    child: Text(
                      'Pick Video',
                      style: TextStyle(fontSize: screenWidth * 0.04),
                    ),
                  ),
                  if (_selectedVideoFile != null)
                    Container(
                      margin: EdgeInsets.only(top: screenWidth * 0.03),
                      child: Text('Selected video: ${_selectedVideoFile!.name}'),
                    ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(fontSize: screenWidth * 0.04),
              ),
            ),
            TextButton(
              onPressed: () async {
                if (_selectedVideo == null && _selectedVideoFile == null) return;
                try {
                  if (_selectedVideo == null) {
                    await ApiService.createVideo(_titleController.text, _descController.text, _selectedVideoFile!);
                  } else {
                    await ApiService.updateVideo(
                      _selectedVideo!.id,
                      _titleController.text,
                      _descController.text,
                      _selectedVideoFile,
                    );
                  }
                  Navigator.pop(context);
                  _refreshVideos();
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              },
              child: Text(
                'Save',
                style: TextStyle(fontSize: screenWidth * 0.04),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'HABARI JEMA',
          style: TextStyle(fontSize: screenWidth * 0.06),
        ),
        backgroundColor: Colors.greenAccent,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth > 600;
          return FutureBuilder<List<Video>>(
            future: futureVideos,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return ListView.builder(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.05, // 5% padding on sides
                    vertical: 16,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    Video vid = snapshot.data![index];
                    return Card(
                      elevation: 4, // Slight shadow for depth
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: EdgeInsets.all(screenWidth * 0.04), // Inner padding
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Title at the top
                            Text(
                              vid.title,
                              style: TextStyle(
                                fontSize: isTablet ? screenWidth * 0.05 : screenWidth * 0.06, // Larger on tablets
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.left,
                            ),
                            SizedBox(height: screenWidth * 0.03), // Spacing
                            // Description below
                            Text(
                              vid.description,
                              style: TextStyle(
                                fontSize: isTablet ? screenWidth * 0.04 : screenWidth * 0.045,
                                color: Colors.grey[800],
                              ),
                              textAlign: TextAlign.left,
                              maxLines: null, // Allow wrapping
                            ),
                            SizedBox(height: screenWidth * 0.03), // Spacing
                            // Play button
                            Center(
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => VideoPlayerScreen(videoUrl: vid.videoUrl),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Play Video',
                                  style: TextStyle(fontSize: screenWidth * 0.04),
                                ),
                              ),
                            ),
                            SizedBox(height: screenWidth * 0.02),
                            // Edit/Delete buttons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.edit,
                                    size: isTablet ? 30 : 24,
                                  ),
                                  onPressed: () => _showEditDialog(vid),
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.delete,
                                    size: isTablet ? 30 : 24,
                                  ),
                                  onPressed: () async {
                                    try {
                                      await ApiService.deleteVideo(vid.id);
                                      _refreshVideos();
                                    } catch (e) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Error: $e')),
                                      );
                                    }
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Error: ${snapshot.error}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                );
              }
              return Center(child: CircularProgressIndicator());
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: Icon(Icons.add, size: screenWidth * 0.07),
      ),
    );
  }
}