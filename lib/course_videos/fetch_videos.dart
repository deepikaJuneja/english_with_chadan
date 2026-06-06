import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class FetchVideos extends StatefulWidget {
  const FetchVideos({super.key});

  @override
  State<FetchVideos> createState() => _FetchVideosState();
}

class _FetchVideosState extends State<FetchVideos> {
  YoutubePlayerController? controller;
  
  bool isBuffering = false;

  @override
  void initState() {
    super.initState();
    controller = YoutubePlayerController(
      initialVideoId: "80VZdsMdTjs",
      flags: const YoutubePlayerFlags(
        hideControls: false,
        autoPlay: true,
        mute: false,
        enableCaption: false,
        hideThumbnail: false,
      ),
    )..addListener(videoListener);
  }

  void videoListener (){
    
    if(controller!.value.playerState == PlayerState.buffering || controller!.value.playerState == PlayerState.unknown){
         print("buffering : ha buffering ho rhi h");
        

    }
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(controller: controller!),

      builder: (context, widget) {
        return Scaffold(
          appBar: AppBar(title: Text("Fetch videos")),
          body: widget,
        );
      },
    );
  }
}
 
 