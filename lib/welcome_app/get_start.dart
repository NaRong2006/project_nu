import 'package:flutter/material.dart';
import 'package:project_nu/auth/login_page.dart';
import 'package:project_nu/auth/register_page.dart';
import 'package:project_nu/widgets/_buildGetStart.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class GetStart extends StatefulWidget {
  const GetStart({super.key});

  @override
  State<GetStart> createState() => _GetStartState();
}

class _GetStartState extends State<GetStart> {
  final PageController pageController = PageController();
  int index = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFCF8F8),
      body: SafeArea(
        child: Column(
          children: [

            // 🔹 ONBOARDING PAGES
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (value) {
                  setState(() {
                    index = value;
                  });
                },
                children:  [
                  buildGetStart(
                    'assets/lotties/1.json',
                    "Upgrade Your Style",
                    "Discover the latest fashion trends and shop your favorite outfits effortlessly.",
                  ),
                  buildGetStart(
                    'assets/lotties/2.json',
                    "Find Your Look",
                    "Explore outfits that match your personality and lifestyle.",
                  ),
                  buildGetStart(
                    'assets/lotties/3.json',
                    "Shop With Ease",
                    "Fast checkout and smooth delivery experience.",
                  ),
                ],
              ),
            ),

            // const SizedBox(height: 30),
            // 🔹 PAGE INDICATOR
            SmoothPageIndicator(
              controller: pageController,
              count: 3,
              effect: const ExpandingDotsEffect(
                dotWidth: 8,
                dotHeight: 8,
                spacing: 6,
                activeDotColor: Color(0xFF111111),
                dotColor: Color(0xFFCCCCCC),
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 ACTION BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF111111),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    if (index < 2) {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => RegisterPage(),));
                    }
                  },
                  child: Text(
                    index == 2 ? "Get Started" : "Continue",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
