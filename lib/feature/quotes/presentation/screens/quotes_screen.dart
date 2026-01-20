import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/feature/quotes/presentation/cubit/quote_cubit.dart';
import 'package:todo/feature/quotes/presentation/cubit/quote_states.dart';
import 'package:todo/feature/quotes/presentation/screens/star_shooting_shower.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/resources/font_manager.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  bool showButton = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Stack(
        children: [
          const MeteorShowerBackground(),
          BlocProvider(
            create: (context) => getIt<QuoteCubit>()..getRandomQuoteToDisplay(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SafeArea(
                child: Column(
                  children: [
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.1.h),
                    BlocBuilder<QuoteCubit, QuoteStates>(
                      builder: (context, state) {
                        final cubit = context.read<QuoteCubit>();

                        if (cubit.quoteEnity != null) {
                          return Shimmer.fromColors(
                            loop: 3,
                            period: Duration(seconds: 3),
                            baseColor: ColorManager.black,
                            highlightColor: ColorManager.or,
                            child: DefaultTextStyle(
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: ColorManager.black,
                                fontSize: FontSizeManager.s32,
                                fontFamily: 'Roboto',
                              ),
                              child: AnimatedTextKit(
                                totalRepeatCount: 1,
                                onFinished: () {
                                  setState(() {
                                    showButton = true;
                                  });
                                },
                                animatedTexts: [
                                  TyperAnimatedText(
                                    cubit.quoteEnity!.quoteText,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedPositioned(
            left: showButton ? 40.w : -200.w,
            bottom: 40.h,
            duration: Duration(milliseconds: 800),
            curve: Curves.easeInOut,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.transparent,
                shadowColor: ColorManager.transparent,
                surfaceTintColor: ColorManager.transparent,
                side: const BorderSide(color: ColorManager.black, width: 1),
              ),
              onPressed: () {
               Navigator.pushNamedAndRemoveUntil(
  context,
  Routes.navbar,
  (route) => false,
);
              },
              child: Text(
                "Lock in",
                style: TextStyle(
                  fontFamily: "Roboto",
                  fontSize: FontSizeManager.s22,
                  fontWeight: FontWeightManager.bold,
                  color: ColorManager.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
