import 'package:flutter/material.dart';
import 'package:flutter_bunny_video_player/flutter_bunny_video_player.dart';
import '../core/utils/secureScreenService.dart';
import 'fetch_course_premium.dart';

class BuunyVideos extends StatefulWidget {
  final String docId;
  const BuunyVideos({super.key, required this.docId});

  @override
  State<BuunyVideos> createState() => _BuunyVideosState();
}

class _BuunyVideosState extends State<BuunyVideos> {
  late Future<Map<String, dynamic>?> _courseFuture;
  final ValueNotifier<String> videoId = ValueNotifier("");
  final ValueNotifier<int> videoIndex = ValueNotifier(0);

  @override
  void initState() {
    super.initState();
    _courseFuture = FetchCoursePremium().fetchDataCourse(id: widget.docId);

    _forceSecure();
  }


  Future<void> _forceSecure() async {
    // 1) Immediately
    await SecureScreenService.enableSecure();

    // 2) First frame ke baad
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await SecureScreenService.enableSecure();
    });

    // 3) Thoda delay ke baad (native player attach hone ke baad)
    Future.delayed(const Duration(milliseconds: 400), () async {
      if (mounted) {
        await SecureScreenService.enableSecure();
      }
    });
  }

  @override
  void dispose() {
    videoId.dispose();
    videoIndex.dispose();

    // Page close hote hi secure OFF
    SecureScreenService.disableSecure();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, data) {
        if (didPop) {
          SecureScreenService.disableSecure();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("English video")),
        body: FutureBuilder<Map<String, dynamic>?>(
          future: _courseFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildLoadingDialog();
            } else if (snapshot.hasError || !snapshot.hasData) {
              return const Center(
                child: Text("Something Went Wrong, please try again"),
              );
            }

            var data = snapshot.data!;
            var videos = data["videos"] as List;
            final screenHeight =  MediaQuery.of(context).size.height;
            return SingleChildScrollView(
              child: Column(
                children: [
                  // Video Player
                  ValueListenableBuilder<String>(
                    valueListenable: videoId,
                    builder: (context, currentIdValue, _) {
                      String effectiveId = currentIdValue.isEmpty
                          ? videos[0]["video_id"]
                          : currentIdValue;

                      return ConstrainedBox(constraints: BoxConstraints(maxHeight: screenHeight * 0.50),
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: BunnyPlayerView(
                            key: ValueKey(effectiveId),
                            accessKey: null,
                            videoId: effectiveId,
                            libraryId: 613183,
                            isPortrait: false,

                            // IMPORTANT:
                            // Test ke liye FALSE rakho.
                            // Agar TRUE pe problem aati hai to Bunny ka internal flag conflict kar raha hai.
                            isScreenShotProtectEnable: false,
                          ),
                        ),
                      );
                    },
                  ),

                  const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Text(
                      "Lectures",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Divider(),

                  // Video List
                  ListView.builder(
                    itemCount: videos.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      var video = videos[index];

                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ValueListenableBuilder<int>(
                          valueListenable: videoIndex,
                          builder: (context, selectedIndex, _) {
                            return Container(
                              width: double.infinity,
                              color: index == selectedIndex
                                  ? Colors.blue.shade50
                                  : Colors.transparent,
                              child: ListTile(
                                onTap: () {
                                  videoId.value = video["video_id"];
                                  videoIndex.value = index;

                                  // Jab video change ho to secure dubara force karo
                                  _forceSecure();
                                },
                                leading: CircleAvatar(
                                  child: Text(video["order"].toString()),
                                ),
                                title: Text(
                                  video["tittle"] ?? "No Title",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  "Duration: ${video["duration"] ?? 'N/A'}",
                                ),
                                trailing: const Icon(
                                  Icons.play_circle_fill,
                                  color: Colors.blue,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingDialog() {
    return Center(
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text(
              "Fetching your course...",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

