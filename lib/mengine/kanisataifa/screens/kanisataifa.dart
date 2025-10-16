import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/picture.dart';
import '../services/api_service.dart';

class KanisaTaifa extends StatefulWidget {
  const KanisaTaifa({super.key});
  @override
  _KanisaTaifaState createState() => _KanisaTaifaState();
}

class _KanisaTaifaState extends State<KanisaTaifa> {
  late Future<List<Picture>> futurePictures;
  final ImagePicker _picker = ImagePicker();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  Picture? _selectedPicture;
  XFile? _selectedImage;

  @override
  void initState() {
    super.initState();
    futurePictures = ApiService.getPictures();
  }

  Future<void> _refreshPictures() async {
    setState(() {
      futurePictures = ApiService.getPictures();
    });
  }

  void _showAddDialog() {
    _selectedPicture = null;
    _titleController.clear();
    _descController.clear();
    _selectedImage = null;
    _showDialog();
  }

  void _showEditDialog(Picture picture) {
    _selectedPicture = picture;
    _titleController.text = picture.title;
    _descController.text = picture.description;
    _selectedImage = null;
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
            _selectedPicture == null ? 'Add Picture' : 'Edit Picture',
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
                      _selectedImage = await _picker.pickImage(source: ImageSource.gallery);
                      if (_selectedImage != null) setState(() {});
                    },
                    child: Text(
                      'Pick Image',
                      style: TextStyle(fontSize: screenWidth * 0.04),
                    ),
                  ),
                  if (_selectedImage != null)
                    Container(
                      margin: EdgeInsets.only(top: screenWidth * 0.03),
                      child: Image.file(
                        File(_selectedImage!.path),
                        height: screenWidth * 0.3,
                        width: screenWidth * 0.3,
                        fit: BoxFit.cover,
                      ),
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
                if (_selectedPicture == null && _selectedImage == null) return;
                try {
                  if (_selectedPicture == null) {
                    await ApiService.createPicture(_titleController.text, _descController.text, _selectedImage!);
                  } else {
                    await ApiService.updatePicture(
                      _selectedPicture!.id,
                      _titleController.text,
                      _descController.text,
                      _selectedImage,
                    );
                  }
                  Navigator.pop(context);
                  _refreshPictures();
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
          'KANISA NA TAIFA',
          style: TextStyle(fontSize: screenWidth * 0.06),
        ),
        backgroundColor: Colors.greenAccent,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth > 600;
          return FutureBuilder<List<Picture>>(
            future: futurePictures,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return ListView.builder(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.05, // 5% padding on sides
                    vertical: 16,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    Picture pic = snapshot.data![index];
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
                              pic.title,
                              style: TextStyle(
                                fontSize: isTablet ? screenWidth * 0.05 : screenWidth * 0.06, // Larger on tablets
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.left,
                            ),
                            SizedBox(height: screenWidth * 0.03), // Spacing
                            // Image centered
                            Center(
                              child: Image.network(
                                pic.imageUrl,
                                width: screenWidth * 0.9, // 90% of screen width
                                height: screenWidth * 0.6, // Maintain aspect ratio
                                fit: BoxFit.cover, // Cover but respect bounds
                                errorBuilder: (context, error, stackTrace) {
                                  print('Image load error: $error for URL: ${pic.imageUrl}');
                                  return Icon(
                                    Icons.broken_image,
                                    size: isTablet ? 60 : 40,
                                  );
                                },
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return CircularProgressIndicator();
                                },
                              ),
                            ),
                            SizedBox(height: screenWidth * 0.03), // Spacing
                            // Description below
                            Text(
                              pic.description,
                              style: TextStyle(
                                fontSize: isTablet ? screenWidth * 0.04 : screenWidth * 0.045,
                                color: Colors.grey[800],
                              ),
                              textAlign: TextAlign.left,
                              maxLines: null, // Allow wrapping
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
                                  onPressed: () => _showEditDialog(pic),
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.delete,
                                    size: isTablet ? 30 : 24,
                                  ),
                                  onPressed: () async {
                                    try {
                                      await ApiService.deletePicture(pic.id);
                                      _refreshPictures();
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