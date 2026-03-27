import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/theme.dart';
import '../../subscription/subscription_cubit.dart';
import '../../subscription/subscription_state.dart';

/// Home screen showing premium content after successful subscription.
///
/// Displays a subscription status badge, a list of mock content cards,
/// and a reset button for testing.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: BlocBuilder<SubscriptionCubit, SubscriptionState>(
            builder: (context, state) {
              final plan = state is Subscribed ? state.plan : 'unknown';
              final planLabel =
                  plan == 'yearly' ? 'Annual Premium' : 'Monthly Premium';

              return CustomScrollView(
                slivers: [
                  // ─── App Bar ───
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Welcome back 👋',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Explore Premium',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.textPrimary,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Reset button (for testing)
                          IconButton(
                            onPressed: () => _showResetDialog(context),
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppTheme.surfaceCard,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.logout_rounded,
                                color: AppTheme.textSecondary,
                                size: 22,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ─── Subscription Badge ───
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryPurple
                                  .withValues(alpha: 0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text('👑',
                                  style: TextStyle(fontSize: 24)),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    planLabel,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Subscription active',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color:
                                          Colors.white.withValues(alpha: 0.8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppTheme.success,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'Active',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ─── Section title ───
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(24, 24, 24, 12),
                      child: Text(
                        'Premium Content',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                  ),

                  // ─── Content cards list ───
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate(
                        _contentCards
                            .map((card) => _ContentCard(data: card))
                            .toList(),
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 32)),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Reset Subscription?',
            style: TextStyle(color: AppTheme.textPrimary)),
        content: const Text(
          'This will clear your subscription and return you to the onboarding flow.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel',
                style: TextStyle(color: AppTheme.textSecondary)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.read<SubscriptionCubit>().reset();
            },
            child: const Text('Reset',
                style: TextStyle(color: AppTheme.accentPink)),
          ),
        ],
      ),
    );
  }
}

// ── Mock Content Data ──

class _ContentCardData {
  final String emoji;
  final String title;
  final String subtitle;
  final String readTime;
  final List<Color> gradient;

  const _ContentCardData({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.readTime,
    required this.gradient,
  });
}

const _contentCards = [
  _ContentCardData(
    emoji: '🧠',
    title: 'Deep Learning Fundamentals',
    subtitle: 'Master neural networks from scratch',
    readTime: '12 min',
    gradient: [Color(0xFF7C3AED), Color(0xFF4F46E5)],
  ),
  _ContentCardData(
    emoji: '🎨',
    title: 'Design Systems at Scale',
    subtitle: 'Building consistent UI component libraries',
    readTime: '8 min',
    gradient: [Color(0xFF06B6D4), Color(0xFF0891B2)],
  ),
  _ContentCardData(
    emoji: '📱',
    title: 'Flutter Performance Tips',
    subtitle: 'Optimize your apps for silky smooth 60fps',
    readTime: '10 min',
    gradient: [Color(0xFFEC4899), Color(0xFFBE185D)],
  ),
  _ContentCardData(
    emoji: '🔒',
    title: 'App Security Best Practices',
    subtitle: 'Protect your users\' data and privacy',
    readTime: '15 min',
    gradient: [Color(0xFF10B981), Color(0xFF059669)],
  ),
  _ContentCardData(
    emoji: '🚀',
    title: 'CI/CD for Mobile Apps',
    subtitle: 'Automate builds, tests, and deployments',
    readTime: '11 min',
    gradient: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
  ),
];

// ── Content Card Widget ──

class _ContentCard extends StatelessWidget {
  final _ContentCardData data;

  const _ContentCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.surfaceCardLight.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          // Emoji icon card
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  data.gradient[0].withValues(alpha: 0.2),
                  data.gradient[1].withValues(alpha: 0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(data.emoji, style: const TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 16),

          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Read time
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.surfaceCardLight.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              data.readTime,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
