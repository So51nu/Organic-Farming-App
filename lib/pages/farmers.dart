// File: farmers.dart

import 'package:flutter/material.dart';
// These imports are necessary to navigate to the other pages using MaterialPageRoute.
// Ensure these files (home_page.dart, about.dart, services.dart) exist in the same directory.
import 'home_page.dart';
import 'about.dart';
import 'services.dart';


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
              // Navigate back or to Home if this is the root
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                // If there's no page to pop to (i.e., this is the first page),
                // replace it with the Home page as a fail-safe.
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
                    "Ecoland | Farmers",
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
              title: const Text("About"),
              onTap: () => onSelect(1),
            ),
            ListTile(
              leading: const Icon(Icons.agriculture_outlined),
              title: const Text("Services"),
              onTap: () => onSelect(2),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Farmers", style: TextStyle(fontWeight: FontWeight.bold)),
              onTap: () => onSelect(3),
            ),
          ],
        ),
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

class FarmersPage extends StatefulWidget {
  const FarmersPage({super.key});

  @override
  State<FarmersPage> createState() => _FarmersPageState();
}

class _FarmersPageState extends State<FarmersPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  // Set the current index to 3, corresponding to the "Farmers" tab.
  final int _currentIndex = 3;

  void _onNavTap(int index) {
    // If the currently selected tab (Farmers) is tapped, do nothing.
    if (index == _currentIndex) {
      return;
    }

    // Use pushReplacement to replace the current page with the new one,
    // which prevents the navigation stack from growing infinitely.
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AboutPage()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ServicesPage()),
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
          // Close the drawer before navigation
          Navigator.pop(context);
          _onNavTap(index);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _TopNavBar(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
              const _HeaderBanner(title: "Meet Our Farmers"),
              const _FarmersGridSection(),
              const _CTASection(),
              const _ContactFooterSection(),
            ],
          ),
        ),
      ),
      // ADDED: Bottom Navigation Bar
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
            icon: Icon(Icons.people_alt_outlined), // Slightly different icon for the bar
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
          image: NetworkImage("https://picsum.photos/seed/farmers-banner/1000/300"),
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

class _FarmersGridSection extends StatelessWidget {
  const _FarmersGridSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        children: [
          const Center(child: _SectionLabel(label: "The Experts Behind The Harvest")),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              "Our Dedicated Team of Organic Farmers",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: kGreen,
              ),
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(builder: (context, constraints) {
            final isWide = constraints.maxWidth > 900;
            final isMedium = constraints.maxWidth > 600;
            final count = isWide ? 4 : (isMedium ? 2 : 1);

            return GridView.count(
              crossAxisCount: count,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 3 / 4.2,
              children: const [
                _FarmerCard(
                  name: "James Albert",
                  role: "Lead Organic Specialist",
                  bio: "Over 20 years of experience in regenerative farming practices.",
                  imageUrl: "https://picsum.photos/seed/f1-lg/900/600",
                ),
                _FarmerCard(
                  name: "David Hower",
                  role: "Agricultural Innovation",
                  bio: "Pioneering the use of smart sensor technology for crop monitoring.",
                  imageUrl: "https://picsum.photos/seed/f2-lg/900/600",
                ),
                _FarmerCard(
                  name: "Dennis Poroma",
                  role: "Soil Health Expert",
                  bio: "Dedicated to natural composting and nutrient cycle optimization.",
                  imageUrl: "https://picsum.photos/seed/f3-lg/900/600",
                ),
                _FarmerCard(
                  name: "Floyd Miles",
                  role: "Horticulturalist",
                  bio: "Specializing in heirloom seeds and diverse crop cultivation.",
                  imageUrl: "https://picsum.photos/seed/f4-lg/900/600",
                ),
                _FarmerCard(
                  name: "Jane Cooper",
                  role: "Livestock Manager",
                  bio: "Ensuring ethical and humane care for all our farm animals.",
                  imageUrl: "https://picsum.photos/seed/f5-lg/900/600",
                ),
                _FarmerCard(
                  name: "Cody Fisher",
                  role: "Distribution Lead",
                  bio: "Manages the entire process from harvest to your doorstep.",
                  imageUrl: "https://picsum.photos/seed/f6-lg/900/600",
                ),
                _FarmerCard(
                  name: "Jenny Wilson",
                  role: "Water Systems Engineer",
                  bio: "Designing efficient irrigation for maximum water conservation.",
                  imageUrl: "https://picsum.photos/seed/f7-lg/900/600",
                ),
                _FarmerCard(
                  name: "Leslie Alex",
                  role: "Apprenticeship Mentor",
                  bio: "Training the next generation of organic farming experts.",
                  imageUrl: "https://picsum.photos/seed/f8-lg/900/600",
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _FarmerCard extends StatelessWidget {
  final String name;
  final String role;
  final String bio;
  final String imageUrl;

  const _FarmerCard({
    required this.name,
    required this.role,
    required this.bio,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6ED),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: Image.network(
              imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: kGreen,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  role,
                  style: const TextStyle(
                    color: kYellow,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  bio,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                    height: 1.4,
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

class _CTASection extends StatelessWidget {
  const _CTASection();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kGreen,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: LayoutBuilder(builder: (context, constraints) {
        final narrow = constraints.maxWidth < 600;

        return Column(
          children: [
            const Text(
              "Join Our Growing Team",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Are you passionate about sustainable farming and organic growth? We're hiring!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
                height: 1.5,
              ),
            ),
            SizedBox(height: narrow ? 20 : 32),
            _PrimaryRoundedButton(
              label: "Explore Career Opportunities",
              onPressed: () {},
              background: kYellow,
            ),
          ],
        );
      }),
    );
  }
}