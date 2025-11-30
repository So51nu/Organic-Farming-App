import 'package:flutter/material.dart';
import 'home_page.dart';
import 'services.dart';
import 'farmers.dart';

// --- Reused Constants and Utility Widgets from home_page.dart ---
const Color kGreen = Color(0xFF0C3B22);
const Color kDarkGreen = Color(0xFF0A8F3D);
const Color kYellow = Color(0xFFF9C513);
const Color kYellowBanner = Color(0xFFFECF4B);

class _SectionLabel extends StatelessWidget {
  final String label;
  final Color color;

  const _SectionLabel({required this.label, this.color = kDarkGreen});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: color,
        fontSize: 14,
        fontWeight: FontWeight.w600,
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
    this.background = kDarkGreen,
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
      child: Text(label),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  final VoidCallback onMenuTap;

  const _TopNavBar({required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: kGreen),
            onPressed: () {
              // Navigate back to the previous screen or Home
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                // If this is the only page, go to home
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              }
            },
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: kGreen,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Icon(Icons.grass, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 8),
                const Flexible(
                  child: Text(
                    "Ecoland | About Us",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: kGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: onMenuTap,
          ),
        ],
      ),
    );
  }
}

class _AppDrawer extends StatelessWidget {
  final ValueChanged<int> onSelect;

  const _AppDrawer({required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: kGreen),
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
              title: const Text("About", style: TextStyle(fontWeight: FontWeight.bold)),
              onTap: () => onSelect(1),
            ),
            ListTile(
              leading: const Icon(Icons.agriculture_outlined),
              title: const Text("Services"),
              onTap: () => onSelect(2),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Farmers"),
              onTap: () => onSelect(3),
            ),
          ],
        ),
      ),
    );
  }
}

// Reused Sections from home_page.dart (kept here as in user's request)
class _StatsBannerSection extends StatelessWidget {
  const _StatsBannerSection();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 600;

        if (isNarrow) {
          return Container(
            color: kYellowBanner,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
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
            color: kYellowBanner,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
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
          color: kGreen,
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
              border: Border.all(color: kDarkGreen, width: 3),
            ),
          ),
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: kDarkGreen,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Icon(Icons.arrow_outward, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

// Reused Footer Section
class _ContactFooterSection extends StatelessWidget {
  const _ContactFooterSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LayoutBuilder(
          builder: (context, c) {
            final narrow = c.maxWidth < 700;

            if (narrow) {
              return Container(
                color: kYellowBanner,
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  children: const [
                    _ContactItem(
                      title: "Phone No:",
                      subtitle: "+123 456 789 963\nMon - Sat : 09.00 - 06.00",
                      icon: Icons.phone_in_talk,
                    ),
                    SizedBox(height: 12),
                    _ContactItem(
                      title: "Email:",
                      subtitle:
                      "framerdevs.official@gmail.com\nhelp.framerDevs@mail.com",
                      icon: Icons.mail_outline,
                    ),
                    SizedBox(height: 12),
                    _ContactItem(
                      title: "Location:",
                      subtitle:
                      "No: 59 A East Madison Street\nBaltimore, MD, USA",
                      icon: Icons.location_on_outlined,
                    ),
                  ],
                ),
              );
            }

            return Container(
              color: kYellowBanner,
              padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Row(
                children: const [
                  Expanded(
                    child: _ContactItem(
                      title: "Phone No:",
                      subtitle: "+123 456 789 963\nMon - Sat : 09.00 - 06.00",
                      icon: Icons.phone_in_talk,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _ContactItem(
                      title: "Email:",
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
                      "No: 59 A East Madison Street\nBaltimore, MD, USA",
                      icon: Icons.location_on_outlined,
                    ),
                  ),
                ],
              ),
            );
          },
        ),

        /// FOOTER
        Container(
          color: kGreen,
          padding:
          const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: LayoutBuilder(
            builder: (context, c) {
              final narrow = c.maxWidth < 800;

              if (narrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _FooterBrand(),
                    SizedBox(height: 18),
                    _FooterLinksColumn(
                      title: "Useful Info",
                      links: ["Blog", "Projects", "404"],
                    ),
                    SizedBox(height: 14),
                    _FooterLinksColumn(
                      title: "Explore",
                      links: ["Services", "Shop", "Contact"],
                    ),
                    SizedBox(height: 14),
                    _FooterNewsletter(),
                    SizedBox(height: 20),
                    Divider(color: Colors.white24),
                    SizedBox(height: 6),
                    Text(
                      "© 2024 All Rights Reserved by FramerDevs",
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ],
                );
              }

              return Column(
                children: [
                  Row(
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
                          title: "Explore",
                          links: ["Services", "Shop", "Contact"],
                        ),
                      ),
                      Expanded(child: _FooterNewsletter()),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: Colors.white24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "© 2024 All Rights Reserved by FramerDevs",
                      style:
                      TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ),
                ],
              );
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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: kGreen,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            "$title\n$subtitle",
            style: const TextStyle(
              color: kGreen,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.grass, color: kGreen),
            ),
            SizedBox(width: 10),
            Text(
              "Ecoland",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Text(
          "Enjoy the freshest fruits, vegetables, and more, cultivated responsibly.",
          style: TextStyle(color: Colors.white70, height: 1.5),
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF143422),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  "Email Address",
                  style: TextStyle(color: Colors.white54),
                ),
              ),
              _PrimaryRoundedButton(
                label: "Subscribe",
                onPressed: () {},
                compact: true,
                background: kYellow, // Use yellow accent for CTA in footer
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

// -----------------------------------------------------

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final int _currentIndex = 1;

  void _onNavTap(int index) {
    if (index == _currentIndex) {
      Navigator.pop(context); // Close drawer if open and tab is tapped
      return;
    }

    // Use pushReplacement to replace the current page with the new one.
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ServicesPage()),
      );
    } else if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const FarmersPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      drawer: _AppDrawer(
        onSelect: (index) {
          Navigator.pop(context); // Close the drawer
          _onNavTap(index);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _TopNavBar(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
              const _HeaderBanner(title: "About Us"),
              const _DetailedAboutSection(),
              const _WhyChooseUsSection(),
              const _StatsBannerSection(),
              const _ContactFooterSection(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: kGreen,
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

class _HeaderBanner extends StatelessWidget {
  final String title;

  const _HeaderBanner({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage("https://picsum.photos/seed/about-banner/1000/300"),
          fit: BoxFit.cover,
          opacity: 0.7,
        ),
        color: kGreen,
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _DetailedAboutSection extends StatelessWidget {
  const _DetailedAboutSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 900;

          final imageWidget = ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.network(
              "https://picsum.photos/seed/about-main/1000/700",
              height: isWide ? 400 : 250,
              width: isWide ? null : double.infinity,
              fit: BoxFit.cover,
            ),
          );

          final textBlock = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SectionLabel(label: "Organic Farming & Agriculture"),
              const SizedBox(height: 10),
              const Text(
                "Our History and Mission",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: kGreen,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Founded in 2005, Ecoland has grown from a small family farm into a leader in sustainable agriculture. Our mission is to provide the highest quality, chemical-free produce while enriching the land we cultivate for future generations. We prioritize health, sustainability, and community trust above all else.",
                style: TextStyle(
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              _PrimaryRoundedButton(
                label: "View Certifications",
                onPressed: () {},
                background: kGreen,
              ),
            ],
          );

          // FIX: Only use Expanded when the Flex direction is horizontal (isWide is true)
          // Otherwise, the vertical Flex (Column) inside a ScrollView will throw the error.
          final children = [
            if (isWide) Expanded(child: imageWidget) else imageWidget,
            SizedBox(width: isWide ? 32 : 0, height: isWide ? 0 : 24),
            if (isWide) Expanded(child: textBlock) else textBlock,
          ];

          return Flex(
            direction: isWide ? Axis.horizontal : Axis.vertical,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          );
        },
      ),
    );
  }
}

class _WhyChooseUsSection extends StatelessWidget {
  const _WhyChooseUsSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F7F7),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: _SectionLabel(label: "Why Choose Us")),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              "The Benefits of Our Farming Process",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: kGreen,
              ),
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;
              final crossAxisCount = isWide ? 3 : 1;

              return GridView.count(
                crossAxisCount: crossAxisCount,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: isWide ? 3.5 : 4,
                children: const [
                  _FeatureBullet(
                    icon: Icons.eco_outlined,
                    title: "Completely Organic",
                    description: "No pesticides, herbicides, or synthetic fertilizers.",
                  ),
                  _FeatureBullet(
                    icon: Icons.health_and_safety_outlined,
                    title: "Enhanced Soil Health",
                    description: "Practicing crop rotation and natural composting methods.",
                  ),
                  _FeatureBullet(
                    icon: Icons.delivery_dining_outlined,
                    title: "Farm-to-Table Freshness",
                    description: "Delivering produce within 24 hours of harvest.",
                  ),
                  _FeatureBullet(
                    icon: Icons.water_drop_outlined,
                    title: "Water Conservation",
                    description: "Using modern drip irrigation techniques to save water.",
                  ),
                  _FeatureBullet(
                    icon: Icons.verified_user_outlined,
                    title: "Guaranteed Quality",
                    description: "Every product undergoes strict quality control checks.",
                  ),
                  _FeatureBullet(
                    icon: Icons.nature_people_outlined,
                    title: "Support Local Community",
                    description: "Proudly supporting local economies and ethical labor.",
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

class _FeatureBullet extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureBullet({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: kYellow,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: kGreen),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: kGreen,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}