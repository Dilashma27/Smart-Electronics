import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {

  final PageController _controller = PageController();

  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'title': 'Shop Genuine Electronics',
      'description':
          'Discover authentic smartphones, laptops, and electronic products from trusted brands.',
    },
    {
      'title': 'Fast & Reliable Delivery',
      'description':
          'Get your favourite electronics delivered quickly and safely to your doorstep.',
    },
    {
      'title': 'Smart Shopping Made Easy',
      'description':
          'Explore amazing deals, compare products, and enjoy a seamless shopping experience.',
    },
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

           
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {
                  _controller.animateToPage(
                    2,
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                },
                child: const Text('Skip'),
              ),
            ),

            // Onboarding Pages
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,

                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },

                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(24.0),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        // First Onboarding Image
                        if (index == 0)
                          ClipOval(
                            child: SizedBox(
                              height: 200,
                              width: 200,
                              child: Image.network(
                                'https://www.tpupolymer.com/js/htmledit/kindeditor/attached/20220729/20220729181358_47088.jpg',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.image_not_supported,
                                    size: 80,
                                  );
                                },
                              ),
                            ),
                          )

                        // Second Onboarding Image
                        else if (index == 1)
                          ClipOval(
                            child: SizedBox(
                              height: 200,
                              width: 200,
                              child: Image.network(
                                'https://cdn.creativefabrica.com/2021/09/21/Fast-Delivery-Icon-Graphics-17621993-1.jpg',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.image_not_supported,
                                    size: 80,
                                  );
                                },
                              ),
                            ),
                          )

                        // Third Onboarding Image
                        else
                          ClipOval(
                            child: SizedBox(
                              height: 200,
                              width: 200,
                              child: Image.network(
                                'https://img.magnific.com/premium-vector/easy-shopping-logo_1199645-37306.jpg?semt=ais_hybrid&w=740&q=80',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.image_not_supported,
                                    size: 80,
                                  );
                                },
                              ),
                            ),
                          ),

                        const SizedBox(height: 30),

                        // Page Title
                        Text(
                          _pages[index]['title']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Page Description
                        Text(
                          _pages[index]['description']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            height: 1.5,
                          ),
                        ),

                      ],
                    ),
                  );
                },
              ),
            ),

            // Page Indicator Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => Container(
                  margin: const EdgeInsets.all(4),
                  height: 10,
                  width: _currentPage == index ? 25 : 10,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? Colors.blue
                        : Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Next / Get Started Button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentPage < 2) {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.pushReplacementNamed(
                        context,
                        '/login',
                      );
                    }
                  },
                  child: Text(
                    _currentPage == 2
                        ? 'Get Started'
                        : 'Next',
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}