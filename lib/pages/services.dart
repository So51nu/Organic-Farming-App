// File: services.dart

import 'package:flutter/material.dart';
// ADDED: Imports for navigation to other pages
import 'home_page.dart';
import 'about.dart';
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
              // Navigate back or to Home if this is the root
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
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
                    "Ecoland | Services",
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
              title: const Text("Services", style: TextStyle(fontWeight: FontWeight.bold)),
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


// Reused Footer Section
class _ContactFooterSection extends StatelessWidget {
  const _ContactFooterSection();
  // ... (Full code for _ContactFooterSection and its children from about.dart/home_page.dart)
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

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  // Set the current index to 2, corresponding to the "Services" tab.
  final int _currentIndex = 2;

  void _onNavTap(int index) {
    // Close the drawer if it's open (for drawer selection)
    if (_scaffoldKey.currentState?.isDrawerOpen == true) {
      Navigator.pop(context);
    }

    // If the currently selected tab (Services, index 2) is tapped, do nothing.
    if (index == _currentIndex) {
      return;
    }

    // Use pushReplacement to replace the current page with the new one.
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
          // Close the drawer before navigating
          Navigator.pop(context);
          _onNavTap(index);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _TopNavBar(onMenuTap: () => _scaffoldKey.currentState?.openDrawer()),
              const _HeaderBanner(title: "Our Services"),
              const _AllServicesGrid(),
              const _WorkStepsSection(),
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
          image: NetworkImage("https://picsum.photos/seed/service-banner/1000/300"),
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

class _AllServicesGrid extends StatelessWidget {
  const _AllServicesGrid();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: _SectionLabel(label: "What We Offer")),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              "Comprehensive Farming Solutions",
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
              final isWide = constraints.maxWidth > 900;
              final isMedium = constraints.maxWidth > 600;
              final crossAxisCount = isWide ? 3 : (isMedium ? 2 : 1);

              return GridView.count(
                crossAxisCount: crossAxisCount,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 4 / 3.5,
                children: const [
                  _ServiceCard(
                    labelChip: "Consulting",
                    title: "Agricultural Consulting",
                    description: "Expert advice on crop planning, disease management, and yield optimization.",
                    imageUrl: "https://picsum.photos/seed/service1/900/600",
                    icon: Icons.lightbulb_outline,
                  ),
                  _ServiceCard(
                    labelChip: "Soil Health",
                    title: "Soil Enhancement & Testing",
                    description: "Comprehensive testing and natural strategies for nutrient-rich, healthy soil.",
                    imageUrl: "https://picsum.photos/seed/service2/900/600",
                    icon: Icons.grass_outlined,
                  ),
                  _ServiceCard(
                    labelChip: "Livestock",
                    title: "Ethical Animal Husbandry",
                    description: "Sustainable and ethical care for livestock, focusing on animal welfare.",
                    imageUrl: "https://picsum.photos/seed/service3/900/600",
                    icon: Icons.pets_outlined,
                  ),
                  _ServiceCard(
                    labelChip: "Water",
                    title: "Precision Irrigation",
                    description: "Implementing modern, efficient irrigation systems to conserve water resources.",
                    imageUrl: "https://picsum.photos/seed/service4/900/600",
                    icon: Icons.water_drop_outlined,
                  ),
                  _ServiceCard(
                    labelChip: "Technology",
                    title: "Smart Farm Technology",
                    description: "Integrating modern sensor technology for real-time monitoring and automation.",
                    imageUrl: "https://picsum.photos/seed/service5/900/600",
                    icon: Icons.memory_outlined,
                  ),
                  _ServiceCard(
                    labelChip: "Products",
                    title: "Organic Product Distribution",
                    description: "Direct distribution of our farm-fresh, certified organic produce to consumers.",
                    imageUrl: "https://picsum.photos/seed/service6/900/600",
                    icon: Icons.local_shipping_outlined,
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
  final IconData icon;

  const _ServiceCard({
    required this.labelChip,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF145422),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: kYellow, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      labelChip,
                      style: const TextStyle(
                        color: kYellow,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white70,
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

class _WorkStepsSection extends StatelessWidget {
  const _WorkStepsSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F7F7),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth > 900;

          if (wide) {
            return Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.network(
                      "https://picsum.photos/seed/steps/900/600",
                      height: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 28),
                const Expanded(child: _WorkStepsText()),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.network(
                  "https://picsum.photos/seed/steps/900/600",
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const _WorkStepsText(),
            ],
          );
        },
      ),
    );
  }
}

class _WorkStepsText extends StatelessWidget {
  const _WorkStepsText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _SectionLabel(label: "Our Working Step"),
        SizedBox(height: 8),
        Text(
          "How We Ensure The Best Results",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: kGreen,
          ),
        ),
        SizedBox(height: 16),
        _StepRow(
          step: "01",
          title: "Initial Consultation & Planning",
          description: "We discuss your needs and develop a customized organic farming plan.",
        ),
        _StepRow(
          step: "02",
          title: "Soil Preparation & Enhancement",
          description: "Enriching the soil with natural, organic components for optimal fertility.",
        ),
        _StepRow(
          step: "03",
          title: "Sustainable Cultivation",
          description: "Monitoring and caring for crops using natural pest control and water-wise methods.",
        ),
        _StepRow(
          step: "04",
          title: "Harvest & Quality Assurance",
          description: "Harvesting at peak freshness and ensuring every product meets our organic standards.",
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
              color: kGreen,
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
                    color: kGreen,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                    height: 1.32,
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
