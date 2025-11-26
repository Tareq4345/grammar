import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:grammar_test/core/themes/app_color.dart';
import 'package:grammar_test/features/detail/viewmodel/detail_viewmodel.dart';

class TopicPage extends ConsumerStatefulWidget {
  final String title;
  const TopicPage({super.key, required this.title});

  @override
  ConsumerState<TopicPage> createState() => _TopicPageState();
}

class _TopicPageState extends ConsumerState<TopicPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(detailViewmodelProvider.notifier).loadTopic(widget.title);
    });
  }

  @override
  Widget build(BuildContext context) {
    final topicState = ref.watch(detailViewmodelProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.title,
          style: GoogleFonts.poppins(
            color: AppColor.textColorColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
          itemCount: topicState?.value?.topics.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                children: [
                  RichText(
                    textAlign: TextAlign.justify,
                    text: TextSpan(
                      text:
                          " ${index + 1}. ${topicState?.value?.topics[index].title}?\n",
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text:
                              '''${topicState?.value?.topics[index].description}''',
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        ),
                        TextSpan(
                          text: '''\nExamples:\n''',
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                          ),
                          children: [
                            TextSpan(
                              text: '''
${topicState?.value?.topics[index].examples}''',
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
//                 RichText(
//                   textAlign: TextAlign.justify,
//                   text: TextSpan(
//                     text: " 2. What is a Proper Noun?\n",
//                     style: GoogleFonts.poppins(
//                       color: Colors.black,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     children: [
//                       TextSpan(
//                         text:
//                             '''A proper noun is the specific name of a person, place, or thing.
// It always begins with a capital letter, no matter where it appears in a sentence.

// Proper Noun (বিশেষ্য নাম) — নির্দিষ্ট ব্যক্তি, স্থান, বস্তু, প্রাণী বা প্রতিষ্ঠানের নাম বোঝায়।
// Common Noun সাধারণ নাম, আর Proper Noun নির্দিষ্ট নাম বোঝায়।''',
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontSize: 14,
//                         ),
//                       ),
//                       TextSpan(
//                         text: '''\n\nExamples:''',
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18,
//                         ),
//                         children: [
//                           TextSpan(
//                             text: '''
// \nPerson ->Tarek, Jannat, Elon Musk, Abraham Lincoln
// Place  -> Dhaka, London, Bangladesh, Eiffel Tower
// Thing: -> iPhone, Facebook, Quran, Titan\n''',
//                             style: GoogleFonts.poppins(
//                               color: Colors.black,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 RichText(
//                   textAlign: TextAlign.justify,
//                   text: TextSpan(
//                     text: "3. What is a Collective Noun?\n",
//                     style: GoogleFonts.poppins(
//                       color: Colors.black,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     children: [
//                       TextSpan(
//                         text:
//                             '''A collective noun is a word that refers to a group of people, animals, or things considered as one unit.

//                           যে বিশেষ্য দ্বারা একাধিক ব্যক্তি, প্রাণী, বস্তু বা জিনিসকে একত্রে একটি সমষ্টি বা দল হিসেবে বোঝানো হয়, তাকে Collective Noun বলে।''',
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontSize: 14,
//                         ),
//                       ),
//                       TextSpan(
//                         text: '''\n\nExamples:\n''',
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18,
//                         ),
//                         children: [
//                           TextSpan(
//                             text: '''
// People->team, class, jury, family
// Animals->herd (of cows), flock (of birds), pack (of wolves)
// Things->bunch (of keys), set (of tools)\n''',
//                             style: GoogleFonts.poppins(
//                               color: Colors.black,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 RichText(
//                   textAlign: TextAlign.justify,
//                   text: TextSpan(
//                     text: "4. What is a Abstract Noun?\n",
//                     style: GoogleFonts.poppins(
//                       color: Colors.black,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     children: [
//                       TextSpan(
//                         text:
//                             '''An abstract noun names feelings, qualities, ideas, or states — things you cannot see or touch, only feel or think about.

//                           যে বিশেষ্য কোনো ভাব, গুণ, অবস্থা বা চিন্তা প্রকাশ করে কিন্তু চোখে দেখা যায় না, ছোঁয়া যায় না, শুধু অনুভব করা যায়, তাকে Abstract Noun বলে।''',
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontSize: 14,
//                         ),
//                       ),
//                       TextSpan(
//                         text: '''\n\nExamples:''',
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18,
//                         ),
//                         children: [
//                           TextSpan(
//                             text: '''
// \nlove, happiness, fear, honesty, truth, freedom, kindness''',
//                             style: GoogleFonts.poppins(
//                               color: Colors.black,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 RichText(
//                   textAlign: TextAlign.justify,
//                   text: TextSpan(
//                     text: "5. What is a Material Noun?\n",
//                     style: GoogleFonts.poppins(
//                       color: Colors.black,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     children: [
//                       TextSpan(
//                         text:
//                             '''A material noun names substances or materials from which things are made.
// They are physical things that you can touch or see.

// যে বিশেষ্য কোনো পদার্থ, উপাদান বা বস্তু বোঝায়, যা দিয়ে অন্য জিনিস তৈরি করা যায়, তাকে Material Noun (দ্রব্যবাচক বিশেষ্য) বলে।''',
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontSize: 14,
//                         ),
//                       ),
//                       TextSpan(
//                         text: '''\n\nExamples:''',
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: 18,
//                         ),
//                         children: [
//                           TextSpan(
//                             text: '''
// \ngold, silver, iron, wood, cotton, water, sugar, milk''',
//                             style: GoogleFonts.poppins(
//                               color: Colors.black,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
                  // SizedBox(height: 16)
                ],
              ),
            );
          }),
    );
  }
}
