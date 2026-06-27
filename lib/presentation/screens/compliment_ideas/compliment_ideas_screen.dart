import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ComplimentIdeasScreen extends StatefulWidget {
  const ComplimentIdeasScreen({super.key});

  @override
  State<ComplimentIdeasScreen> createState() => _ComplimentIdeasScreenState();
}

class _ComplimentIdeasScreenState extends State<ComplimentIdeasScreen> {
  String _selectedCategory = 'Flirty';

  final List<String> _categories = ['Sweet', 'Playful', 'Admiring', 'Flirty', 'Funny'];

  final Map<String, List<String>> _ideas = {
    'Sweet': [
      "Your smile could brighten anyone's day 😊",
      "There's something really special about you.",
      "You seem like the kind of person who makes everywhere better.",
      "I love how genuine you come across in your profile.",
      "You have a warmth that's really refreshing to see.",
    ],
    'Playful': [
      "Are you always this interesting or is your profile just showing off? 😄",
      "I'm blaming you when I'm late to work for scrolling too long.",
      "Okay your dog definitely knows you're cooler than me.",
      "Challenge: find someone who smiles as naturally as you do.",
      "Pretty sure your laugh is contagious even through photos.",
    ],
    'Admiring': [
      "The way you've described yourself is genuinely impressive.",
      "You sound like someone who has their life together in the best way.",
      "Your passion for what you do really comes through.",
      "You seem like you'd make every conversation memorable.",
      "Something about your energy is really magnetic.",
    ],
    'Flirty': [
      "Not gonna lie, your smile stopped my scroll 😍",
      "You're trouble, I can already tell — the good kind.",
      "If you're as fun in person as your profile, I'm in.",
      "I think we'd make a dangerously good team 🍷📸",
      "You've got a vibe I can't quite look away from.",
      "Coffee, you, and good conversation — when's good for you?",
    ],
    'Funny': [
      "Your profile should come with a warning label 😅",
      "I've been trying to think of something clever to say for 10 mins... hi.",
      "Okay I laughed at your bio. Marry me? Just kidding. Maybe.",
      "You had me at the cat photo.",
      "Is it weird that I showed your profile to my friends? Asking for a friend.",
    ],
  };

  @override
  Widget build(BuildContext context) {
    final ideas = _ideas[_selectedCategory] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Gradient header
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFE8D5F5), Color(0xFFF5D5E8), Color(0xFFD5E8F5)],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Back button
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_rounded, color: AppColors.textDark),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('💬', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 12),
                  const Text(
                    'Compliment Ideas',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textDark),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'pick one to make a great first impression',
                    style: TextStyle(fontSize: 14, color: AppColors.textMedium),
                  ),
                  const SizedBox(height: 20),

                  // Category tabs
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (_, i) {
                        final cat = _categories[i];
                        final isSelected = cat == _selectedCategory;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedCategory = cat),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected ? AppColors.primary : AppColors.divider,
                              ),
                            ),
                            child: Text(
                              cat,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? Colors.white : AppColors.textDark,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Ideas list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: ideas.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                return GestureDetector(
                  onTap: () {
                    Navigator.pop(context, ideas[i]);
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.divider),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(ideas[i], style: AppTextStyles.body),
                  ),
                );
              },
            ),
          ),

          // Bottom button
          Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, MediaQuery.of(context).padding.bottom + 12),
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
              ),
              child: const Text('Select a compliment', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
            ),
          ),
        ],
      ),
    );
  }
}
