import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../widgets/home_widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SignSight'),
        backgroundColor: const Color(0xFF2C2A4A),
        elevation: 0,
      ),
      body: ResponsiveBuilder(
        builder: (context, sizingInformation) {
          final bool isMobile =
              sizingInformation.deviceScreenType == DeviceScreenType.mobile;
          return HomePageContent(isMobile: isMobile);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Translate',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF2C2A4A),
        onTap: _onItemTapped,
      ),
    );
  }
}

class HomePageContent extends StatelessWidget {
  final bool isMobile;
  const HomePageContent({super.key, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16.0 : 64.0, vertical: 32.0),
        child: Column(
          children: [
            const Text(
              'SignSight',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'Breaking communication barriers with real-time sign language translation',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.camera_alt_outlined),
              label: const Text('Start Translating'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F4C7A),
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
                textStyle: const TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 48),
            _buildFeaturesSection(isMobile),
            const SizedBox(height: 48),
            const HowItWorksSection(),
            const SizedBox(height: 48),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesSection(bool isMobile) {
    final List<Widget> featureCards = [
      const FeatureCard(
        icon: Icons.camera_alt,
        title: 'Capture Signs',
        subtitle: 'Use your camera to capture sign language in real-time.',
      ),
      const FeatureCard(
        icon: Icons.translate,
        title: 'Text Translation',
        subtitle: 'Convert signs to readable text instantly.',
      ),
      const FeatureCard(
        icon: Icons.volume_up,
        title: 'Voice Output',
        subtitle: 'Listen to spoken translations for better communication.',
      ),
    ];

    if (isMobile) {
      return Column(
        children: featureCards
            .map((card) => Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: card,
                ))
            .toList(),
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: featureCards
            .map((card) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: card,
                  ),
                ))
            .toList(),
      );
    }
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.camera_alt),
          label: const Text('Start Translating'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4F4C7A),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.history),
          label: const Text('View History'),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF4F4C7A),
            side: const BorderSide(color: Color(0xFF4F4C7A)),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          ),
        ),
      ],
    );
  }
}
