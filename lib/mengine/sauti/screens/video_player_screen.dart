import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerScreen({super.key, required this.videoUrl});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late final Player _player;
  late final VideoController _controller;
  bool _isInitialized = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    print('Initializing MediaKit with URL: ${widget.videoUrl}');
    _initializeVideoPlayer();
  }

  Future<void> _initializeVideoPlayer() async {
    try {
      // Ensure MediaKit is initialized (redundant if called in main.dart, but safe)
      MediaKit.ensureInitialized();
      _player = Player();
      _controller = VideoController(_player);
      print('Opening media: ${widget.videoUrl}');
      await _player.open(Media(widget.videoUrl));
      await _player.play();
      print('MediaKit initialized successfully');
      setState(() {
        _isInitialized = true;
      });
    } catch (e, stackTrace) {
      print('MediaKit initialization error: $e\n$stackTrace');
      setState(() {
        _errorMessage = 'Failed to load video: $e';
      });
    }
  }

  @override
  void dispose() {
    print('Disposing MediaKit Player');
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Player'),
      ),
      body: _errorMessage != null
          ? Center(child: Text(_errorMessage!, style: const TextStyle(color: Colors.red)))
          : !_isInitialized
              ? const Center(child: CircularProgressIndicator())
              : SizedBox.expand(
                  child: Video(
                    controller: _controller,
                    controls: AdaptiveVideoControls, // Optional: Adds default video controls
                  ),
                ),
    );
  }
}