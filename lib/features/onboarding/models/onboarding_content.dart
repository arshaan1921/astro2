class OnboardingContent {
  final String title;
  final String description;
  final String image;

  OnboardingContent({
    required this.title,
    required this.description,
    required this.image,
  });
}

final List<OnboardingContent> onboardingContents = [
  OnboardingContent(
    title: "Discover Your Destiny",
    description: "Unlock the secrets of your life through the power of numerology.",
    image: "assets/images/onboarding1.png",
  ),
  OnboardingContent(
    title: "Unlock Life Path & Hidden Numbers",
    description: "Calculate your life path, destiny, and soul numbers accurately.",
    image: "assets/images/onboarding2.png",
  ),
  OnboardingContent(
    title: "Know Yourself Better",
    description: "Deep dive into your personality and future predictions.",
    image: "assets/images/onboarding3.png",
  ),
];
