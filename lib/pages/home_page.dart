import 'package:flutter/material.dart';
import 'about.dart';
import 'farmers.dart';
import 'services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Section Keys for scrolling (kept for future if needed)
  final homeKey = GlobalKey();
  final aboutKey = GlobalKey();
  final servicesKey = GlobalKey();
  final farmersKey = GlobalKey();

  int _currentIndex = 0;

  void _onNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AboutPage()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ServicesPage()),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FarmersPage()),
      );
    }
    // index 0 = Home, stay on this page
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,

      // LEFT DRAWER
      drawer: _AppDrawer(
        onSelect: (index) {
          Navigator.pop(context);
          _onNavTap(index);
        },
      ),

      // MAIN BODY
      body: HomeContent(
        scrollController: _scrollController,
        homeKey: homeKey,
        aboutKey: aboutKey,
        servicesKey: servicesKey,
        farmersKey: farmersKey,
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),

      // BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF0C3B22),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: "About",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.agriculture_outlined),
            label: "Services",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt_outlined),
            label: "Farmers",
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  final ScrollController scrollController;
  final GlobalKey homeKey;
  final GlobalKey aboutKey;
  final GlobalKey servicesKey;
  final GlobalKey farmersKey;
  final VoidCallback onMenuTap;

  const HomeContent({
    super.key,
    required this.scrollController,
    required this.homeKey,
    required this.aboutKey,
    required this.servicesKey,
    required this.farmersKey,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        controller: scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(key: homeKey, child: _TopNavBar(onMenuTap: onMenuTap)),
            const _HeroSection(),
            const _StatsBannerSection(),
            Container(key: servicesKey, child: const _ServicesSection()),
            Container(key: aboutKey, child: const _AboutSection()),
            const _ProjectsSection(),
            const _WorkStepsSection(),
            Container(key: farmersKey, child: const _FarmersSection()),
            const _ContactFooterSection(),
          ],
        ),
      ),
    );
  }
}

/// TOP NAV BAR — mobile + desktop responsive
class _TopNavBar extends StatelessWidget {
  final VoidCallback onMenuTap;

  const _TopNavBar({required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 900;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      child: isWide
          ? Row(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF0C3B22),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Icon(Icons.grass, color: Colors.white),
              ),
              const SizedBox(width: 10),
              const Text(
                "Ecoland",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0C3B22),
                ),
              ),
            ],
          ),
          const Spacer(),
          const _NavItem("Home", isActive: true),
          const _NavItem("About Us"),
          const _NavItem("Essential Pages"),
          const _NavItem("Shop"),
          const SizedBox(width: 24),
          _PrimaryRoundedButton(
            label: "Get Started Now",
            onPressed: () {},
          ),
        ],
      )
          : Row(
        children: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: onMenuTap,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0C3B22),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Icon(Icons.grass,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 8),
                const Flexible(
                  child: Text(
                    "Ecoland",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0C3B22),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// NAV BAR TEXT ITEM
class _NavItem extends StatelessWidget {
  final String label;
  final bool isActive;

  const _NavItem(this.label, {this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 16,
          fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
          color: isActive ? const Color(0xFFF9C513) : Colors.black87,
        ),
      ),
    );
  }
}

/// HERO SECTION — buttons wrapped (no horizontal overflow)
class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 900;

    return SizedBox(
      height: isWide ? size.height * 0.7 : size.height * 0.8,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            "https://picsum.photos/seed/farm-hero/1400/900",
            fit: BoxFit.cover,
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xCC0C3B22), Color(0x88000000)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 550),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0C3B22),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: const Color(0xFFF9C513),
                          width: 1.5,
                        ),
                      ),
                      child: const Text(
                        "We are Producing Natural Products",
                        style: TextStyle(
                          color: Color(0xFFF9C513),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      "Organic Farming\nand Agriculture",
                      style: TextStyle(
                        fontSize: 44,
                        height: 1.1,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "A successful middle-sized farm may generate "
                          "annual revenue of \$500,000 - \$5 million.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),

                    /// Wrap → NO HORIZONTAL OVERFLOW EVER
                    Wrap(
                      spacing: 14,
                      runSpacing: 12,
                      children: [
                        _PrimaryRoundedButton(
                          label: "Discover More",
                          onPressed: () {},
                          background: const Color(0xFF0A8F3D),
                        ),
                        _OutlinedRoundedButton(
                          label: "See All Service",
                          onPressed: () {},
                          borderColor: const Color(0xFFF9C513),
                          textColor: const Color(0xFFF9C513),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// =================================================
/// STATS SECTION
/// =================================================
class _StatsBannerSection extends StatelessWidget {
  const _StatsBannerSection();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 600;

        if (isNarrow) {
          return Container(
            color: const Color(0xFFFECF4B),
            padding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [
                _StatsItem(title: "100K+ Client With\nPositive Reviews"),
                SizedBox(height: 16),
                Center(child: _StatsCenterBadge()),
                SizedBox(height: 16),
                _StatsItem(
                  title: "Healthy Life With\nFresh Products",
                  alignEnd: false,
                ),
              ],
            ),
          );
        } else {
          return Container(
            color: const Color(0xFFFECF4B),
            padding:
            const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _StatsItem(
                  title: "100K+ Client With\nPositive Reviews",
                ),
                _StatsCenterBadge(),
                _StatsItem(
                  title: "Healthy Life With\nFresh Products",
                  alignEnd: true,
                ),
              ],
            ),
          );
        }
      },
    );
  }
}

class _StatsItem extends StatelessWidget {
  final String title;
  final bool alignEnd;
  const _StatsItem({required this.title, this.alignEnd = false});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignEnd ? Alignment.centerRight : Alignment.centerLeft,
      child: Text(
        title,
        textAlign: alignEnd ? TextAlign.right : TextAlign.left,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xFF0C3B22),
        ),
      ),
    );
  }
}

class _StatsCenterBadge extends StatelessWidget {
  const _StatsCenterBadge();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: const Color(0xFF0A8F3D), width: 3),
            ),
          ),
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: const Color(0xFF0A8F3D),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Icon(Icons.arrow_outward, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

/// =================================================
/// SERVICES SECTION
/// =================================================
class _ServicesSection extends StatelessWidget {
  const _ServicesSection();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionLabel(label: "Our Services"),
          const SizedBox(height: 8),
          const Text(
            "We Offers Eco & Agriculture Services",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: green,
            ),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 900;
              final isMedium = constraints.maxWidth > 600;
              final crossAxisCount = isWide ? 3 : (isMedium ? 2 : 1);

              return GridView.count(
                crossAxisCount: crossAxisCount,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 4 / 3,
                children: const [
                  _ServiceCard(
                    labelChip: "Agricultural Consulting",
                    title: "Agricultural Consulting",
                    description:
                    "Commitment to organic, chemical free produce from the farm.",
                    imageUrl:
                    "https://picsum.photos/seed/service1/900/600",
                  ),
                  _ServiceCard(
                    labelChip: "Soil Enhancement",
                    title: "Soil Fertilization",
                    description:
                    "Comprehensive soil testing and enhancement strategies.",
                    imageUrl:
                    "https://picsum.photos/seed/service2/900/600",
                  ),
                  _ServiceCard(
                    labelChip: "Animal Husbandry",
                    title: "Dairy Production",
                    description:
                    "Direct delivery of fresh, farm grown products to your doorstep.",
                    imageUrl:
                    "https://picsum.photos/seed/service3/900/600",
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String labelChip;
  final String title;
  final String description;
  final String imageUrl;
  const _ServiceCard({
    required this.labelChip,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    // IMPORTANT FIX: use Expanded children so content always fits in grid cell
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        color: const Color(0xFF145422),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Image.network(
                imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: const Color(0xFFF9C513),
                          width: 1.3,
                        ),
                      ),
                      child: Text(
                        labelChip,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFF9C513),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// =================================================
/// ABOUT SECTION
/// =================================================
class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);

    return Container(
      color: green,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 900;

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.network(
                      "https://picsum.photos/seed/about/1000/700",
                      height: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 32),
                const Expanded(
                  child: _AboutTextBlock(),
                ),
              ],
            );
          } else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.network(
                    "https://picsum.photos/seed/about/1000/700",
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                const _AboutTextBlock(),
              ],
            );
          }
        },
      ),
    );
  }
}

class _AboutTextBlock extends StatelessWidget {
  const _AboutTextBlock();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _SectionLabel(
          label: "About Us",
          color: Color(0xFFF9C513),
        ),
        SizedBox(height: 10),
        Text(
          "We’re Best Agriculture & Organic Farms",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 16),
        _AboutBullet(
          icon: Icons.verified,
          title: "100% Guaranteed Organic Product",
          description:
          "Daily care, feeding, and access to riding arenas and trails.",
        ),
        SizedBox(height: 14),
        _AboutBullet(
          icon: Icons.food_bank,
          title: "Top-Quality Healthy Foods Production",
          description: "Seasonal crops using sustainable farming practices.",
        ),
        SizedBox(height: 18),
        Text(
          "We believe in responsible farming techniques that prioritize "
              "the health of our land and customers.",
          style: TextStyle(
            color: Colors.white70,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _AboutBullet extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const _AboutBullet({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF0A8F3D),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style:
                const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// =================================================
/// PROJECTS SECTION
/// =================================================
class _ProjectsSection extends StatelessWidget {
  const _ProjectsSection();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionChip(label: "Recently Completed"),
          const SizedBox(height: 8),
          const Text(
            "Recently Completed Project",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: green,
            ),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 900;
              final isMedium = constraints.maxWidth > 600;
              final crossAxisCount = isWide ? 4 : (isMedium ? 2 : 1);

              return GridView.count(
                crossAxisCount: crossAxisCount,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 3 / 4,
                children: const [
                  _ProjectCard(
                    title: "Agriculture Farming",
                    imageUrl:
                    "https://picsum.photos/seed/project1/900/600",
                  ),
                  _ProjectCard(
                    title: "Fertilizers & Pesticides",
                    imageUrl:
                    "https://picsum.photos/seed/project2/900/600",
                  ),
                  _ProjectCard(
                    title: "Eco and Agriculture",
                    imageUrl:
                    "https://picsum.photos/seed/project3/900/600",
                  ),
                  _ProjectCard(
                    title: "Harvest Innovations",
                    imageUrl:
                    "https://picsum.photos/seed/project4/900/600",
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  const _ProjectCard({
    required this.title,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(imageUrl, fit: BoxFit.cover),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.black87],
                begin: Alignment.center,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// =================================================
/// WORK STEPS SECTION
/// =================================================
class _WorkStepsSection extends StatelessWidget {
  const _WorkStepsSection();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 900;

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.network(
                      "https://picsum.photos/seed/worksteps/1000/700",
                      height: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 28),
                const Expanded(child: _WorkStepsText()),
              ],
            );
          } else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Image.network(
                    "https://picsum.photos/seed/worksteps/1000/700",
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                const _WorkStepsText(),
              ],
            );
          }
        },
      ),
    );
  }
}

class _WorkStepsText extends StatelessWidget {
  const _WorkStepsText();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _SectionLabel(label: "Our Working Step"),
        SizedBox(height: 8),
        Text(
          "How We Do Agricultural Work",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: green,
          ),
        ),
        SizedBox(height: 16),
        _StepRow(
          step: "01",
          title: "Schedule Your Experience",
          description:
          "Enrich soil with nutrients for healthy crop growth.",
        ),
        _StepRow(
          step: "02",
          title: "Get Professional Advice",
          description:
          "Carefully planned growing strategies ensure optimal growth.",
        ),
        _StepRow(
          step: "03",
          title: "Meet Our Expert Farmer",
          description:
          "Monitor and care for crops with sustainable practices.",
        ),
        _StepRow(
          step: "04",
          title: "Now Get the Best Products",
          description:
          "Harvest at peak freshness and deliver straight to you.",
        ),
      ],
    );
  }
}

class _StepRow extends StatelessWidget {
  final String step;
  final String title;
  final String description;
  const _StepRow({
    required this.step,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            step,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: green,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// =================================================
/// FARMERS SECTION
/// =================================================
class _FarmersSection extends StatelessWidget {
  const _FarmersSection();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);

    return Container(
      color: green,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const _SectionChip(
            label: "Our Farmers",
            background: Colors.transparent,
            borderColor: Color(0xFFF9C513),
            textColor: Color(0xFFF9C513),
          ),
          const SizedBox(height: 10),
          const Text(
            "We Have Lot’s Of Experience\nTeam Members",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 22),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 900;
              final isMedium = constraints.maxWidth > 600;
              final crossAxisCount = isWide ? 4 : (isMedium ? 2 : 1);

              return GridView.count(
                crossAxisCount: crossAxisCount,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 3 / 4,
                children: const [
                  _FarmerCard(
                    name: "James Albert",
                    role: "Lead Farmer",
                    imageUrl: "https://picsum.photos/seed/farmer1/900/600",
                  ),
                  _FarmerCard(
                    name: "David M Hower",
                    role: "Head of Agricultural Innovation",
                    imageUrl: "https://picsum.photos/seed/farmer2/900/600",
                  ),
                  _FarmerCard(
                    name: "Dennis Poroma",
                    role: "Food Farmer",
                    imageUrl: "https://picsum.photos/seed/farmer3/900/600",
                  ),
                  _FarmerCard(
                    name: "Floyd Miles",
                    role: "Garden Farmer",
                    imageUrl: "https://picsum.photos/seed/farmer4/900/600",
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FarmerCard extends StatelessWidget {
  final String name;
  final String role;
  final String imageUrl;
  const _FarmerCard({
    required this.name,
    required this.role,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    // IMPORTANT FIX: use Expanded to avoid vertical overflow in grid tiles
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        color: const Color(0xFF145422),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 4,
              child: Image.network(
                imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      role,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// =================================================
/// CONTACT & FOOTER SECTION
/// =================================================
class _ContactFooterSection extends StatelessWidget {
  const _ContactFooterSection();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);
    const yellow = Color(0xFFFECF4B);

    return Column(
      children: [
        // CONTACT STRIP
        LayoutBuilder(
          builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 700;

            if (isNarrow) {
              return Container(
                color: yellow,
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 20),
                child: Column(
                  children: const [
                    _ContactItem(
                      title: "Phone No:",
                      subtitle:
                      "+123 456 789 963\nMon - Sat : 09.00 to 06.00",
                      icon: Icons.phone_in_talk,
                    ),
                    SizedBox(height: 12),
                    _ContactItem(
                      title: "Email Address:",
                      subtitle:
                      "framerdevs.official@gmail.com\nhelp.framerDevs@mail.com",
                      icon: Icons.mail_outline,
                    ),
                    SizedBox(height: 12),
                    _ContactItem(
                      title: "Location:",
                      subtitle:
                      "No: 59 A East Madison Street\nBaltimore, MD, USA, 4508",
                      icon: Icons.location_on_outlined,
                    ),
                  ],
                ),
              );
            } else {
              return Container(
                color: yellow,
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    Expanded(
                      child: _ContactItem(
                        title: "Phone No:",
                        subtitle:
                        "+123 456 789 963\nMon - Sat : 09.00 to 06.00",
                        icon: Icons.phone_in_talk,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _ContactItem(
                        title: "Email Address:",
                        subtitle:
                        "framerdevs.official@gmail.com\nhelp.framerDevs@mail.com",
                        icon: Icons.mail_outline,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _ContactItem(
                        title: "Location:",
                        subtitle:
                        "No: 59 A East Madison Street\nBaltimore, MD, USA, 4508",
                        icon: Icons.location_on_outlined,
                      ),
                    ),
                  ],
                ),
              );
            }
          },
        ),

        // FOOTER MAIN
        Container(
          color: green,
          padding:
          const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 800;

              if (isNarrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FooterBrand(),
                    const SizedBox(height: 18),
                    const _FooterLinksColumn(
                      title: "Useful Info",
                      links: ["Blog", "Projects", "404"],
                    ),
                    const SizedBox(height: 14),
                    const _FooterLinksColumn(
                      title: "Explore More",
                      links: ["Services", "Shop", "Contact"],
                    ),
                    const SizedBox(height: 14),
                    const _FooterNewsletter(),
                    const SizedBox(height: 20),
                    const Divider(color: Colors.white24),
                    const SizedBox(height: 6),
                    const Text(
                      "© 2024 All Right Reserved by FramerDevs",
                      style:
                      TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ],
                );
              } else {
                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(child: _FooterBrand()),
                        Expanded(
                          child: _FooterLinksColumn(
                            title: "Useful Info",
                            links: ["Blog", "Projects", "404"],
                          ),
                        ),
                        Expanded(
                          child: _FooterLinksColumn(
                            title: "Explore More",
                            links: ["Services", "Shop", "Contact"],
                          ),
                        ),
                        Expanded(child: _FooterNewsletter()),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Divider(color: Colors.white24),
                    const SizedBox(height: 6),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "© 2024 All Right Reserved by FramerDevs",
                        style: TextStyle(
                            color: Colors.white54, fontSize: 12),
                      ),
                    ),
                  ],
                );
              }
            },
          ),
        ),
      ],
    );
  }
}

class _ContactItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  const _ContactItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: green,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            "$title\n$subtitle",
            style: const TextStyle(
              color: green,
              fontSize: 13,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterBrand extends StatelessWidget {
  const _FooterBrand();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0C3B22);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Icon(
                Icons.grass,
                color: green,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              "Ecoland",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          "Enjoy the freshest fruits, vegetables, and more, cultivated with sustainable practices.",
          style: TextStyle(
            color: Colors.white70,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _FooterLinksColumn extends StatelessWidget {
  final String title;
  final List<String> links;

  const _FooterLinksColumn({
    required this.title,
    required this.links,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FooterHeading(title),
        const SizedBox(height: 8),
        for (final l in links) _FooterLink(l),
      ],
    );
  }
}

class _FooterNewsletter extends StatelessWidget {
  const _FooterNewsletter();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FooterHeading("Subscribe Newsletter"),
        const SizedBox(height: 8),
        const Text(
          "Sign up to get updates & news.",
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF143422),
            borderRadius: BorderRadius.circular(999),
          ),
          padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  "Email Address",
                  style: TextStyle(
                    color: Colors.white54,
                  ),
                ),
              ),
              _PrimaryRoundedButton(
                label: "Subscribe Now",
                onPressed: () {},
                compact: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FooterHeading extends StatelessWidget {
  final String text;
  const _FooterHeading(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  const _FooterLink(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 13,
        ),
      ),
    );
  }
}

/// =================================================
/// SMALL REUSABLE WIDGETS
/// =================================================
class _SectionLabel extends StatelessWidget {
  final String label;
  final Color color;
  const _SectionLabel({
    required this.label,
    this.color = const Color(0xFF0A8F3D),
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: color,
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
    );
  }
}

class _SectionChip extends StatelessWidget {
  final String label;
  final Color background;
  final Color borderColor;
  final Color textColor;
  const _SectionChip({
    required this.label,
    this.background = const Color(0xFFEFF6ED),
    this.borderColor = const Color(0xFFEFF6ED),
    this.textColor = const Color(0xFF0C3B22),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}

class _PrimaryRoundedButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color background;
  final bool compact;
  const _PrimaryRoundedButton({
    required this.label,
    required this.onPressed,
    this.background = const Color(0xFF0A8F3D),
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: background,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 16 : 24,
          vertical: compact ? 8 : 12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}

class _OutlinedRoundedButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color borderColor;
  final Color textColor;
  const _OutlinedRoundedButton({
    required this.label,
    required this.onPressed,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(Icons.arrow_forward, size: 18, color: textColor),
      label: Text(
        label,
        style: TextStyle(color: textColor),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: borderColor, width: 1.6),
        padding:
        const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}

/// =================================================
/// APP DRAWER
/// =================================================
class _AppDrawer extends StatelessWidget {
  final ValueChanged<int> onSelect;

  const _AppDrawer({required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFF0C3B22),
              ),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "Ecoland",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text("Home"),
              onTap: () => onSelect(0),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("About"),
              onTap: () => onSelect(1),
            ),
            ListTile(
              leading: const Icon(Icons.agriculture_outlined),
              title: const Text("Services"),
              onTap: () => onSelect(2),
            ),
            ListTile(
              leading: const Icon(Icons.people_alt_outlined),
              title: const Text("Farmers"),
              onTap: () => onSelect(3),
            ),
          ],
        ),
      ),
    );
  }
}
