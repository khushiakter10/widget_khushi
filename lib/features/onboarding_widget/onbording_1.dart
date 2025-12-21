// import 'package:flutter/material.dart';
//
// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({super.key});
//
//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }
//
// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final PageController _pageController = PageController();
//   int currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Expanded(
//             child: PageView(
//               controller: _pageController,
//               onPageChanged: (index) {
//                 setState(() {
//                   currentIndex = index;
//                 });
//               },
//               children: const [
//                 OnboardItem(number: "1"),
//                 OnboardItem(number: "2"),
//                 OnboardItem(number: "3"),
//               ],
//             ),
//           ),
//
//           /// Indicator
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(3, (index) {
//               return Container(
//                 margin: const EdgeInsets.all(4),
//                 width: currentIndex == index ? 20 : 8,
//                 height: 8,
//                 decoration: BoxDecoration(
//                   color: currentIndex == index
//                       ? Colors.red
//                       : Colors.grey,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               );
//             }),
//           ),
//
//           const SizedBox(height: 20),
//
//           /// Button
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: ElevatedButton(
//               onPressed: () {
//                 if (currentIndex < 2) {
//                   _pageController.nextPage(
//                     duration: const Duration(milliseconds: 300),
//                     curve: Curves.easeIn,
//                   );
//                 } else {
//                   // TODO: Navigate to Login / Home
//                 }
//               },
//               child: Text(currentIndex == 2 ? "Get Started" : "Next"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// /// Single Onboarding Item
// class OnboardItem extends StatelessWidget {
//   final String number;
//   const OnboardItem({super.key, required this.number});
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text(
//         number,
//         style: const TextStyle(
//           fontSize: 120,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<OnboardData> onboardPages = [
    OnboardData(
      image: Icons.phone_android,
      title: "Welcome to Widget Khushi",
      description: "Your journey with Flutter starts here!",
      color: Colors.redAccent,
    ),
    OnboardData(
      image: Icons.design_services,
      title: "Design Beautiful UIs",
      description: "Create clean and modern UI effortlessly.",
      color: Colors.blueAccent,
    ),
    OnboardData(
      image: Icons.emoji_events,
      title: "Achieve Your Goals",
      description: "Track your progress and reach success.",
      color: Colors.greenAccent,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(), // swipe off
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemCount: onboardPages.length,
              itemBuilder: (context, index) {
                final page = onboardPages[index];
                return OnboardItem(
                  image: page.image,
                  title: page.title,
                  description: page.description,
                  color: page.color,
                );
              },
            ),
          ),

          /// Indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(onboardPages.length, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.all(4),
                width: currentIndex == index ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentIndex == index ? Colors.red : Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),

          const SizedBox(height: 20),

          /// Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                if (currentIndex < onboardPages.length - 1) {
                  _pageController.animateToPage(
                    currentIndex + 1,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                  );
                } else {
                  // TODO: Navigate to Home / Login
                }
              },
              child: Text(
                currentIndex == onboardPages.length - 1
                    ? "Get Started"
                    : "Next",
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Onboarding Data Model
class OnboardData {
  final IconData image;
  final String title;
  final String description;
  final Color color;

  OnboardData({
    required this.image,
    required this.title,
    required this.description,
    required this.color,
  });
}

/// Single Onboarding Item
class OnboardItem extends StatelessWidget {
  final IconData image;
  final String title;
  final String description;
  final Color color;

  const OnboardItem({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color.withOpacity(0.1),
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            image,
            size: 150,
            color: color,
          ),
          const SizedBox(height: 40),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
