import 'dart:io';
import 'package:alama/data/services/exporter.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerWidget extends StatefulWidget {
  final File file;

  const VideoPlayerWidget({super.key, required this.file});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(widget.file)
      ..initialize().then((_) {
        setState(() {}); // Refresh after initialization
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
    setState(() {
      _isPlaying = _controller.value.isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? Stack(
              alignment: Alignment.center,
              children: [
        SizedBox(
          // aspectRatio: _controller.value.aspectRatio,
          height: 200,
          width: double.infinity,
          child: VideoPlayer(_controller),
        ),
        GestureDetector(
          onTap: _togglePlayPause,
          child: Container(
            color: Colors.black26, // tap area
            child: Icon(
              _isPlaying ? Icons.pause_circle : Icons.play_circle,
              color: Colors.white,
              size: 56,
            ),
          ),
        ),
              ],
            )
        : const Center(child: CircularProgressIndicator());
  }
}
