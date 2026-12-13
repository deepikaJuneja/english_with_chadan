import 'package:cached_network_image/cached_network_image.dart';
import 'package:chadanenglish/features/home/home_first/home_bloc/home_first_cubit.dart';
import 'package:chadanenglish/features/home/home_first/home_bloc/home_first_state.dart';
import 'package:chadanenglish/features/home/home_widget/shimmer.dart';
import 'package:chadanenglish/features/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../more_details/more_details_view.dart';

class FirstItem extends StatefulWidget {
  const FirstItem({super.key});

  @override
  State<FirstItem> createState() => _FirstItemState();
}

class _FirstItemState extends State<FirstItem> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<HomeFirstCubit>(context).courseDataFetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          "English With Chandan",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileScreen()),
              );
            },
            child: SizedBox(
              height: 40,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset("aesstes/img.png"),
                  ),
                  SizedBox(width: 10),
                ],
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<HomeFirstCubit, HomeState>(
        builder: (context, homeState) {
          if (homeState is LoadingHomeState) {
        return SingleChildScrollView(
          child: Column(
            children: [
              // Container(
              //   height: 100,
              //   width: double.infinity,
              //   color: Colors.brown,
              // ),
              ShimmerView(),
              ShimmerView(),
              ShimmerView(),
            ],
          ),
        );
          }
          if (homeState is ErrorHomeState) {
            return Center(child: Text(homeState.error));
          }
          if (homeState is LoadedHomeState) {
            var data = homeState.data;
            if (data.isNotEmpty) {
              return Center(
                child: SizedBox(
                  width: MediaQuery.sizeOf(context).width > 750 ? 750: double.infinity,
                  child: ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: CachedNetworkImage(
                          imageUrl: data[index].imageUrl,

                          placeholder: (context, placholder) {
                            return ShimmerView();
                          },
                          imageBuilder: (context, imageProvider) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                SizedBox(height: 10),
                                Text(
                                  data[index].title,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 10),
                                InkWell(
                                  onTap: (){
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MoreDetailsScreen(
                                          tittle: data[index].title,
                                          price: data[index].price,
                                          imageUrl: data[index].imageUrl,
                                          courseSyllabus:
                                          data[index].courseSyllabus,
                                          offerings: data[index].offerings,
                                          packageName: data[index].packageName,
                                          courseName: data[index].title,
                                          productId: data[index].productId,
                                        ),
                                      ),
                                    );
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadiusGeometry.circular(20),
                                    child: Image(
                                      image: imageProvider,
                                      width: double.infinity,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MoreDetailsScreen(
                                          tittle: data[index].title,
                                          price: data[index].price,
                                          imageUrl: data[index].imageUrl,
                                          courseSyllabus:
                                              data[index].courseSyllabus,
                                          offerings: data[index].offerings,
                                          packageName: data[index].packageName,
                                          courseName: data[index].title,
                                          productId: data[index].productId,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        "More Details",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Icon(Icons.arrow_forward_outlined),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              );
            }
          }

          return SizedBox();
        },
      ),
    );
  }
}
