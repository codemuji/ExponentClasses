import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class MyCoursesChapterDetailScreen extends StatefulWidget {
  final String chapterTitle;
  final Color accent;

  const MyCoursesChapterDetailScreen({
    super.key,
    required this.chapterTitle,
    required this.accent,
  });

  @override
  State<MyCoursesChapterDetailScreen> createState() =>
      _MyCoursesChapterDetailScreenState();
}

class _MyCoursesChapterDetailScreenState
    extends State<MyCoursesChapterDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final tabs = const ['Videos'];

  List<Map<String, dynamic>> videos = [];
  bool isLoading = true;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
    fetchVideos();
  }

  Future<void> fetchVideos() async {
    debugPrint('Fetching videos from API...');
    setState(() {
      isLoading = true;
      hasError = false;
    });
    try {
      final response = await http
          .get(Uri.parse(
              'https://indiawebdesigns.in/app/eduapp/user-app/get_grid_videos.php'))
          .timeout(const Duration(seconds: 10), onTimeout: () {
        debugPrint('API request timed out');
        throw Exception('API request timed out');
      });
      debugPrint('API raw response: \\${response.body}');
      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        videos = List<Map<String, dynamic>>.from(data['videos']);
        debugPrint('Fetched videos:');
        for (var v in videos) {
          debugPrint(v.toString());
        }
      } else {
        debugPrint('API returned error status');
        hasError = true;
      }
    } catch (e) {
      debugPrint('Exception in fetchVideos: \\${e.toString()}');
      hasError = true;
    }
    setState(() {
      isLoading = false;
    });
  }

  void _showFullScreenVideo(BuildContext context, String videoId) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: YoutubePlayer(
                  controller: YoutubePlayerController(
                    initialVideoId: videoId,
                    flags: const YoutubePlayerFlags(
                      autoPlay: true,
                      mute: false,
                    ),
                  ),
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: widget.accent,
                ),
              ),
              Positioned(
                top: 16,
                left: 16,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 32),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVideoGrid() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (hasError || videos.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.play_circle_fill,
                size: 48, color: const Color(0xFF94A3B8)),
            const SizedBox(height: 12),
            Text(
              hasError ? 'Failed to load videos' : 'No videos available yet',
              style: GoogleFonts.poppins(
                color: const Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 16 / 10,
      ),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        final url = video['URL'] ?? '';
        final videoId = YoutubePlayer.convertUrlToId(url) ?? '';
        final thumbnailUrl = video['Thumbnail']?.isNotEmpty == true
            ? video['Thumbnail']
            : (videoId.isNotEmpty
                ? 'https://img.youtube.com/vi/$videoId/0.jpg'
                : 'https://via.placeholder.com/320x180?text=No+Thumbnail');

        return GestureDetector(
          onTap: () {
            if (videoId.isNotEmpty) {
              _showFullScreenVideo(context, videoId);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text('Invalid or missing YouTube video URL.')),
              );
            }
          },
          child: Card(
            elevation: 4,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    thumbnailUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: Center(
                          child: Icon(Icons.broken_image,
                              size: 48, color: Colors.grey[500]),
                        ),
                      );
                    },
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.18),
                  ),
                  Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    right: 8,
                    child: Text(
                      video['Title'] ?? '',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        shadows: [
                          const Shadow(
                            blurRadius: 4,
                            color: Colors.black,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.grey[900]),
        title: Text(
          widget.chapterTitle,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            color: Colors.grey[900],
            fontSize: 16,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: accent,
          labelColor: Colors.grey[900],
          unselectedLabelColor: Colors.blueGrey,
          indicatorWeight: 3,
          labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          tabs: tabs.map((t) => Tab(text: t)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVideoGrid(),
        ],
      ),
    );
  }
}
