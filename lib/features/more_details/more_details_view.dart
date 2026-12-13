import 'package:cached_network_image/cached_network_image.dart';
import 'package:chadanenglish/core/constants/app_icons.dart';
import 'package:chadanenglish/core/constants/app_spacing.dart';
import 'package:chadanenglish/core/constants/app_strings/home_strings.dart';
import 'package:chadanenglish/features/more_details/more_details_widget/purchase_cubit.dart';
import 'package:chadanenglish/features/more_details/more_details_widget/purchased_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/flushbaar.dart';
import 'more_details_widget/bottom_sheet.dart';
import 'more_details_widget/course_enrolled_bottom_sheet.dart';

class MoreDetailsScreen extends StatefulWidget {
  final String imageUrl;
  final String price;
  final List<String> courseSyllabus;
  final String tittle;
  final String offerings;
  final String packageName;
  final String courseName;
  final String productId;
  const MoreDetailsScreen({
    super.key,
    required this.price,
    required this.courseSyllabus,
    required this.imageUrl,
    required this.tittle,
    required this.offerings,
    required this.courseName,
    required this.packageName,
    required this.productId,
  });

  @override
  State<MoreDetailsScreen> createState() => _MoreDetailsScreenState();
}

class _MoreDetailsScreenState extends State<MoreDetailsScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    final isTab = screenSize.shortestSide > 600;
    final bool isTabletLandscape = isTab && isLandscape;
    return BlocListener<PurchaseDataCubit, PurchasedDataState>(
      listener: (context, state) {
        if (state is LoadingPurchaseDataState) {
          showDialog(
            context: context,
            builder: (context) {
              return Center(child: CircularProgressIndicator());
            },
          );
        }

        if (state is ErrorPurchaseDataState) {
          Navigator.pop(context);
          FlushBaar.flusBaar(Message: state.error.toString(), context: context);
        }

        if (state is LoadedPurchaseDataState) {
          Navigator.pop(context);
          var fetchPurchaseCourse = state.purchasedData;
          if (fetchPurchaseCourse.isNotEmpty) {
            Timestamp expiryTimeStamp = fetchPurchaseCourse["expiryTime"];
            DateTime expiryTime = expiryTimeStamp.toDate();
            if (DateTime.now().isBefore(expiryTime) &&
                fetchPurchaseCourse["success"]) {
              courseEnrolledBottomSheet(
                context: context,
                courseName: widget.courseName,
                expiryDate:
                    '${expiryTime.day}-${expiryTime.month}-${expiryTime.year}',
              );
            }
          } else if (fetchPurchaseCourse.isEmpty) {
            customBottomSheet(
              context: context,
              offering: widget.offerings,
              packageName: widget.packageName,
              courseName: widget.courseName,
            );
          } else {
            customBottomSheet(
              context: context,
              offering: widget.offerings,
              packageName: widget.packageName,
              courseName: widget.courseName,
            );
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: AppSpacing.vxs,
          backgroundColor: Colors.white,
          bottom: PreferredSize(
            preferredSize: const Size(double.infinity, 60),
            child: AppBar(
              backgroundColor: Colors.white,
              leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(AppIcons.popIcon),
              ),
              title: titleText(text: widget.tittle),
              centerTitle: true,
            ),
          ),
        ),

        body: SafeArea(
          top: false,
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsetsGeometry.symmetric(
                    horizontal: AppSpacing.xs,
                  ),

                  child: Column(
                    crossAxisAlignment: .start,
                    children: [

                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(AppSpacing.md),
                          child: CachedNetworkImage(
                            imageUrl: widget.imageUrl,
                            width: isTabletLandscape
                                ? screenSize.width * 0.6
                                : null,
                            height: isTabletLandscape
                                ? screenSize.height * 0.50
                                : (isLandscape ? screenSize.height * 0.40 : null),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      titleText(text: HomeStrings.courseIncludesTitle),
                      const SizedBox(height: AppSpacing.xs),
                      labelText(text: HomeStrings.classAccessLabel),
                      const SizedBox(height: AppSpacing.vxs),
                      labelText(text: HomeStrings.classTypeLabel),
                      const SizedBox(height: AppSpacing.md),

                      titleText(text: HomeStrings.requirementTitle),
                      const SizedBox(height: AppSpacing.xs),
                      labelText(text: HomeStrings.noDegreeRequired),
                      const SizedBox(height: AppSpacing.vxs),
                      labelText(text: HomeStrings.mobileAppOnlyAccess),

                      const SizedBox(height: AppSpacing.md),
                      titleText(text: HomeStrings.courseSyllabusTitle),
                      const SizedBox(height: AppSpacing.xs),
                      ListView.separated(
                        separatorBuilder: (_, juniorIndex) => const Divider(),
                        itemCount: widget.courseSyllabus.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, i) {
                          return SizedBox(
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: SizedBox(
                                    child: Center(
                                      child: labelText(text: "${i + 1}"),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 9,
                                  child: SizedBox(
                                    child: labelText(
                                      text: widget.courseSyllabus[i],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      SizedBox(height: AppSpacing.customSpacing(90)),
                    ],
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 70,
                  width: double.infinity,
                  color: Colors.white,
                  child: Row(
                    children: [
                      SizedBox(width: 20),
                      Text(
                        "₹${widget.price}",

                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 30),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            BlocProvider.of<PurchaseDataCubit>(
                              context,
                            ).dataPurchased(purchaseDoc: widget.productId);
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellow.shade400,
                            foregroundColor: Colors.black,
                            fixedSize: Size(100, 45),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text(
                            HomeStrings.buyNowButton,
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),

                      SizedBox(width: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget titleText({required String text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Text(
        text,
        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget labelText({required String text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Text(
        text,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
    );
  }
}
