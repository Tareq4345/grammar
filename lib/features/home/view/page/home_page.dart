import 'package:flutter/material.dart';
import 'package:grammar_test/core/routes/app_routes.dart';
import 'package:grammar_test/core/themes/app_color.dart';
import 'package:grammar_test/core/themes/app_text_styles.dart';
import 'package:grammar_test/core/utils/responsive.dart';
import 'package:grammar_test/features/home/models/category_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Grammar Topics",
          style: AppTextStyles.heading1(color: AppColor.textColorColor),
        ),
        centerTitle: true,
        // backgroundColor: AppColor.primaryColor,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categoryList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final category = categoryList[index];

          return GestureDetector(
            onTap: () {
              // Navigate to quiz page (later)
              Navigator.of(context)
                  .pushNamed(AppRoutes.topic, arguments: category.title);
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColor.primaryColor.withValues(alpha: 0.9),
                    AppColor.primaryColor.withValues(alpha: 0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.primaryColor.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Subtle background pattern (optional)
                  Positioned(
                    right: -20,
                    bottom: -20,
                    child: Icon(
                      Icons.school_rounded,
                      size: 100,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),

                  // Foreground content
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: res.wp(10),
                            backgroundColor:
                                Colors.white.withValues(alpha: 0.2),
                            child: Icon(
                              Icons.book_rounded,
                              color: Colors.white,
                              size: res.wp(10),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            category.title,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.heading2(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          // const SizedBox(height: 4),
                          // Text(
                          //   category.description,
                          //   textAlign: TextAlign.center,
                          //   style: AppTextStyles.body(
                          //     color: Colors.white.withValues(alpha:0.9),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
