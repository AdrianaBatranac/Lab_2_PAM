import 'package:flutter/material.dart';
import 'app_images.dart';
import 'course_display.dart';
import 'widgets/course_card.dart';
import 'widgets/suggestion_card.dart';
import 'widgets/category_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learning App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Plus Jakarta Sans',
      ),
      home: const LearningHomePage(),
    );
  }
}

class LearningHomePage extends StatelessWidget {
  const LearningHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _WelcomeTitle(),
                  Icon(Icons.notifications, color: Color(0xFF00707E), size: 20),
                ],
              ),

              const SizedBox(height: 20),

              // Search bar
              const _SearchBar(),

              const SizedBox(height: 20),

              // Continue Watching
              const Text(
                'Continue Watching',
                style: TextStyle(
                  color: Color(0xFF00434C),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 15),

              CourseCard(
                title: 'UI/UX Design Essentials',
                subtitle: 'Tech Innovations University',
                rating: 4.9,
                progress: 0.79,
                progressText: '79% Completed',
                imageAsset: AppImages.courseThumb1,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CourseDisplay()),
                ),
              ),
              const SizedBox(height: 10),
              CourseCard(
                title: 'Graphic Design Fundamentals',
                subtitle: 'Creative Arts Institute',
                rating: 4.7,
                progress: 0.35,
                progressText: '35% Completed',
                imageAsset: AppImages.courseThumb2,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CourseDisplay()),
                ),
              ),

              const SizedBox(height: 25),

              // Categories
              const _SectionHeader(title: 'Categories'),
              const SizedBox(height: 15),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    CategoryButton('Graphic Design'),
                    SizedBox(width: 10),
                    CategoryButton('User Interface'),
                    SizedBox(width: 10),
                    CategoryButton('User Experience'),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Suggestions
              const _SectionHeader(title: 'Suggestions for You'),
              const SizedBox(height: 15),

              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    SuggestionCard(
                      title: 'Typography and Layout Design',
                      subtitle: 'Visual Communication College',
                      rating: 4.7,
                      assetPath: AppImages.suggestion1,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const CourseDisplay()),
                      ),
                    ),
                    const SizedBox(width: 15),
                    SuggestionCard(
                      title: 'Branding and Identity Design',
                      subtitle: 'Innovation and Design School',
                      rating: 4.4,
                      assetPath: AppImages.suggestion2,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const CourseDisplay()),
                      ),
                    ),
                    const SizedBox(width: 15),
                    SuggestionCard(
                      title: 'Web Design Fundamentals',
                      subtitle: 'Web Development University',
                      rating: 4.9,
                      assetPath: AppImages.suggestion3,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const CourseDisplay()),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Top Courses
              const _SectionHeader(title: 'Top Courses'),
              const SizedBox(height: 15),

              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    SuggestionCard(
                      title: 'Animation and Motion Graphics',
                      subtitle: 'Animation Institute of Digital Arts',
                      rating: 4.7,
                      assetPath: AppImages.top1,
                    ),
                    SizedBox(width: 15),
                    SuggestionCard(
                      title: 'Game Design and Development',
                      subtitle: 'Game Development Academy',
                      rating: 4.4,
                      assetPath: AppImages.top2,
                    ),
                    SizedBox(width: 15),
                    SuggestionCard(
                      title: 'Product Design and Innovation',
                      subtitle: 'Product Design Institute',
                      rating: 4.9,
                      assetPath: AppImages.top3,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

// --- small UI pieces used above ---

class _WelcomeTitle extends StatelessWidget {
  const _WelcomeTitle();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        children: [
          TextSpan(
            text: 'Welcome ',
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(
            text: 'Sidra',
            style: TextStyle(
              color: Color(0xFF00434C),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD9D9D9)),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Search',
              style: TextStyle(
                color: Color(0xFF898787),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(
              color: const Color(0xFF898787),
              borderRadius: BorderRadius.circular(7.5),
            ),
            child: const Icon(Icons.search, color: Colors.white, size: 10),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF00434C),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: const Text(
            'See All',
            style: TextStyle(
              color: Color(0xFF6C6C6C),
              fontSize: 10,
              fontWeight: FontWeight.w400,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
