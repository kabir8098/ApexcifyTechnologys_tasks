import 'package:apexcify_technologys_tasks/views/screens/screen_fitness_tracker.dart';
import 'package:apexcify_technologys_tasks/views/screens/screen_profile.dart';
import 'package:apexcify_technologys_tasks/views/screens/screen_profile_card.dart';
import 'package:apexcify_technologys_tasks/views/screens/screen_random+quote_generator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScreenDashboard extends StatelessWidget {
   ScreenDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverPadding(
            padding:  EdgeInsets.all(20.0),
            sliver: SliverGrid(
              gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildListDelegate([
                _buildTaskCard(
                  title: "Profile Page",
                  subtitle: "View user profile details",
                  icon: Icons.person_rounded,
                  color:  Color(0xFF6C63FF),
                  onTap: () => Get.to(() => ScreenProfile()),
                ),
                _buildTaskCard(
                  title: "Random Quote",
                  subtitle: "Get inspired daily",
                  icon: Icons.format_quote_rounded,
                  color:  Color(0xFFFF6584),
                  onTap: () => Get.to(() => ScreenRandomQuoteGenerator()),
                ),
                _buildTaskCard(
                  title: "Profile Card",
                  subtitle: "Stylish business card UI",
                  icon: Icons.badge_rounded,
                  color:  Color(0xFF38B000),
                  onTap: () => Get.to(() => ScreenProfileCard()),
                ),
                _buildTaskCard(
                  title: "Fitness Tracker",
                  subtitle: "Log and track steps",
                  icon: Icons.fitness_center_rounded,
                  color:  Color(0xFFFF9F1C),
                  onTap: () => Get.to(() => ScreenFitnessTracker()),
                ),
              ]),
            ),
          ),
           SliverToBoxAdapter(
            child: SizedBox(height: 40), // Bottom padding
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 220.0,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor:  Color(0xFF2B2D42),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding:  EdgeInsets.only(left: 20, bottom: 20, right: 20),
        title:  Text(
          "Flutter Developer\nTasks",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 22,
            height: 1.2,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration:  BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF2B2D42),
                    Color(0xFF4A4E69)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            Positioned(
              right: -50,
              top: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Positioned(
              right: 80,
              bottom: -30,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.08),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 15,
            offset:  Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          splashColor: color.withOpacity(0.1),
          highlightColor: color.withOpacity(0.05),
          child: Padding(
            padding:  EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:  EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 32),
                ),
                 Spacer(),
                Text(
                  title,
                  style:  TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2B2D42),
                    height: 1.2,
                  ),
                ),
                 SizedBox(height: 6),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
