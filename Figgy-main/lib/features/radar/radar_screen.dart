import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  ChatMessage({required this.text, required this.isUser});
}

class RadarScreen extends StatefulWidget {
  const RadarScreen({super.key});

  @override
  State<RadarScreen> createState() => _RadarScreenState();
}

class _RadarScreenState extends State<RadarScreen> {
  int _selectedTab = 1; // Default to Zones tab to match screenshots
  final MapController _mapController = MapController();
  
  final TextEditingController _chatController = TextEditingController();
  final List<ChatMessage> _messages = [
    ChatMessage(text: "Hi Ravi! T Nagar is risky today — heavy rain and a road protest. I'd suggest going to Adyar. Lots of demand there right now and the roads are clear. Want me to explain anything?", isUser: false),
  ];
  bool _isTyping = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 16,
        title: Row(
          children: [
            const Text(
              'figgy',
              style: TextStyle(
                color: Color(0xFFEA580C), // Orange
                fontSize: 22,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFF4ADE80),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Live',
              style: TextStyle(
                color: Color(0xFF166534), // Dark Green
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF0E6), // Light orange background
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFFED7AA)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🏍️', style: TextStyle(fontSize: 12)),
                    const SizedBox(width: 6),
                    const Text(
                      'Ravi',
                      style: TextStyle(
                        color: Color(0xFFC2410C), // Orange text
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                Row(
                  children: [
                    _buildTab(0, 'Radar', Icons.satellite_alt_rounded),
                    _buildTab(1, 'Zones', Icons.location_on),
                    _buildTab(2, 'Ask AI', Icons.smart_toy_rounded),
                  ],
                ),
                const Divider(height: 1, color: Color(0xFFE5E7EB), thickness: 1),
              ],
            ),
          ),
        ),
      ),
      body: _selectedTab == 0 
          ? _buildRadarTab() 
          : (_selectedTab == 1 ? _buildZonesTab() : _buildAskAITab()),
    );
  }

  Widget _buildTab(int index, String title, IconData iconData) {
    final isSelected = _selectedTab == index;
    final color = isSelected ? const Color(0xFFEA580C) : const Color(0xFF4B5563);
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white, // Ensures the entire area registers taps
            border: Border(
              bottom: BorderSide(
                color: isSelected ? const Color(0xFFEA580C) : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(iconData, color: color, size: 16),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---- RADAR TAB ----
  Widget _buildRadarTab() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRadarMap(),
            const SizedBox(height: 16),
            _buildAvoidCard(),
            const SizedBox(height: 16),
            _buildGoCard(),
            const SizedBox(height: 24),
            const Text(
              'WHAT\'S HAPPENING',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF6B7280),
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 12),
            _buildWhatsHappeningCard(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  // ---- ZONES TAB ----
  Widget _buildZonesTab() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth > 700;
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: Text(
                'ALL ZONES NEAR YOU',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF6B7280),
                  letterSpacing: 0.5,
                ),
              ),
            ),
            Expanded(
              child: isWide 
                ? GridView.count(
                    padding: const EdgeInsets.all(16),
                    crossAxisCount: 2,
                    childAspectRatio: 1.8,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: [
                      _buildAdyarZoneCard(),
                      _buildAnnaNagarZoneCard(),
                      _buildTNagarZoneCard(),
                      _buildNungambakkamZoneCard(),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildAdyarZoneCard(),
                      const SizedBox(height: 12),
                      _buildAnnaNagarZoneCard(),
                      const SizedBox(height: 12),
                      _buildTNagarZoneCard(),
                      const SizedBox(height: 12),
                      _buildNungambakkamZoneCard(),
                      const SizedBox(height: 100),
                    ],
                  ),
            ),
          ],
        );
      }
    );
  }

  Widget _buildAdyarZoneCard() {
    return _buildBaseZoneCard(
      avatarLetter: 'C',
      avatarColor: const Color(0xFFEA580C),
      avatarBg: const Color(0xFFFEF0E6),
      title: 'Adyar',
      subtitle: '3.2 km · 8 min by bike',
      statusText: 'Best now',
      statusIcon: Icons.local_fire_department_rounded,
      statusColor: const Color(0xFFEA580C),
      statusBg: const Color(0xFFFEF0E6),
      badges: [
        _buildBadge('+₹180 boost', isGreen: true),
        _buildBadge('12 orders'),
        _buildBadge('No rain'),
        _buildBadge('Clear roads'),
        _buildBadge('IPL surge'),
      ],
      footerText: 'Highest earning zone right now',
      buttonText: 'Go here',
      onButtonTap: () => _handleGoToZone('Adyar', 13.0067, 80.2578),
    );
  }

  Widget _buildAnnaNagarZoneCard() {
    return _buildBaseZoneCard(
      avatarLetter: 'A',
      avatarColor: const Color(0xFF22C55E),
      avatarBg: const Color(0xFFDCFCE7),
      title: 'Anna Nagar',
      subtitle: '1.8 km · 5 min by bike',
      statusText: 'Safe',
      statusIcon: Icons.check_box_rounded,
      statusColor: const Color(0xFF16A34A),
      statusBg: const Color(0xFFDCFCE7),
      badges: [
        _buildBadge('+₹90 est.', isGreen: true),
        _buildBadge('9 orders'),
        _buildBadge('Partly cloudy'),
        _buildBadge('Good traffic'),
      ],
      footerText: 'Good backup option',
      buttonText: 'Go here',
      onButtonTap: () => _handleGoToZone('Anna Nagar', 13.0850, 80.2101),
    );
  }

  Widget _buildTNagarZoneCard() {
    return _buildBaseZoneCard(
      avatarLetter: 'B',
      avatarColor: const Color(0xFFB45309),
      avatarBg: const Color(0xFFFEF3C7),
      title: 'T Nagar',
      subtitle: '0 km · you are here',
      statusText: 'Caution',
      statusIcon: Icons.warning_rounded,
      statusColor: const Color(0xFF92400E),
      statusBg: const Color(0xFFFEF3C7),
      badges: [
        _buildBadge('Rain active', isRed: true),
        _buildBadge('5 orders'),
        _buildBadge('Road blocked'),
        _buildBadge('Orders dropping'),
      ],
      footerWidget: Row(
        children: [
          const Icon(Icons.shield, color: Color(0xFF3B82F6), size: 16),
          const SizedBox(width: 6),
          const Text('Protection is ON for you', style: TextStyle(color: Color(0xFF92400E), fontSize: 13, fontWeight: FontWeight.w800)),
        ],
      ),
      buttonText: 'View shield',
    );
  }

  Widget _buildNungambakkamZoneCard() {
    return _buildBaseZoneCard(
      avatarLetter: 'D',
      avatarColor: const Color(0xFFB91C1C),
      avatarBg: const Color(0xFFFEE2E2),
      title: 'Nungambakkam',
      subtitle: '4.1 km · 11 min by bike',
      statusText: 'Avoid',
      statusIcon: Icons.block,
      statusColor: const Color(0xFFB91C1C),
      statusBg: const Color(0xFFFEE2E2),
      badges: [
        _buildBadge('Strike signal', isRed: true),
        _buildBadge('Bad air', isRed: true),
        _buildBadge('2 orders only'),
      ],
      footerText: 'Very low demand today',
      onButtonTap: () => _handleGoToZone('Nungambakkam', 13.0597, 80.2425),
    );
  }

  Widget _buildBaseZoneCard({
    required String avatarLetter,
    required Color avatarColor,
    required Color avatarBg,
    required String title,
    required String subtitle,
    required String statusText,
    required IconData statusIcon,
    required Color statusColor,
    required Color statusBg,
    required List<Widget> badges,
    String? footerText,
    Widget? footerWidget,
    String? buttonText,
    VoidCallback? onButtonTap,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isSmall = constraints.maxWidth < 320;
        
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ]
          ),
          child: Padding(
            padding: EdgeInsets.all(isSmall ? 12.0 : 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: isSmall ? 36 : 44,
                      height: isSmall ? 36 : 44,
                      decoration: BoxDecoration(
                        color: avatarBg,
                        borderRadius: BorderRadius.circular(isSmall ? 8 : 12),
                      ),
                      alignment: Alignment.center,
                      child: Text(avatarLetter, style: TextStyle(color: avatarColor, fontSize: isSmall ? 16 : 18, fontWeight: FontWeight.w900)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: TextStyle(color: Colors.black, fontSize: isSmall ? 14 : 16, fontWeight: FontWeight.w800)),
                          Text(subtitle, style: TextStyle(color: Colors.grey.shade700, fontSize: isSmall ? 11 : 13, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(statusIcon, color: statusColor, size: isSmall ? 10 : 12),
                          const SizedBox(width: 4),
                          Text(statusText, style: TextStyle(color: statusColor, fontSize: isSmall ? 10 : 11, fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: badges,
                ),
                if (footerText != null || footerWidget != null || buttonText != null) ...[
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (footerWidget != null)
                        Expanded(child: footerWidget)
                      else if (footerText != null)
                        Expanded(
                          child: Text(
                            footerText, 
                            style: TextStyle(color: const Color(0xFF374151), fontSize: isSmall ? 12 : 13, fontWeight: FontWeight.w600),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          )
                        ),
                      
                      if (buttonText != null) ...[
                        const SizedBox(width: 12),
                        InkWell(
                          onTap: onButtonTap,
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: isSmall ? 12 : 16, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: const Color(0xFFD1D5DB)),
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  buttonText, 
                                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: isSmall ? 12 : 14)
                                ),
                                if (!isSmall) ...[
                                  const SizedBox(width: 4),
                                  const Icon(Icons.arrow_forward_ios_rounded, size: 10),
                                ]
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildBadge(String text, {bool isGreen = false, bool isRed = false}) {
    Color bgColor = const Color(0xFFF3F4F6);
    Color textColor = const Color(0xFF4B5563);
    Color borderColor = const Color(0xFFE5E7EB);

    if (isGreen) {
      bgColor = const Color(0xFFDCFCE7);
      textColor = const Color(0xFF166534);
      borderColor = const Color(0xFF86EFAC);
    } else if (isRed) {
      bgColor = const Color(0xFFFEE2E2);
      textColor = const Color(0xFFB91C1C);
      borderColor = const Color(0xFFFCA5A5);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20), // Pill shape based on images
        border: Border.all(color: borderColor),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ---- ASK AI TAB ----
  Widget _buildAskAITab() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _messages.length + (_isTyping ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == _messages.length && _isTyping) {
                return _buildTypingIndicator();
              }
              final msg = _messages[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: msg.isUser ? _buildUserMessage(msg.text) : _buildAIMessage(msg.text),
              );
            },
          ),
        ),
        if (_messages.length == 1) // Only show suggestions at the start
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ask anything:',
                  style: TextStyle(
                    color: Color(0xFF4B5563),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  children: [
                    _buildSuggestionChip('Where to earn most today?'),
                    _buildSuggestionChip('How does my protection work?'),
                    _buildSuggestionChip('Will rain stop soon?'),
                    _buildSuggestionChip('What is AQI?'),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        _buildChatInput(),
      ],
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: _buildAIMessage("Thinking..."),
    );
  }

  Future<void> _handleGoToZone(String name, double lat, double lng) async {
    // 1. Show the "White Loading Screen" transition
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return Container(
            color: Colors.white,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Animated Connection UI
                  SizedBox(
                    width: 200,
                    height: 100,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Connection Line
                        Container(
                          width: 120,
                          height: 2,
                          color: const Color(0xFFEA580C).withOpacity(0.2),
                        ),
                        // Moving Dot
                        const AnimatedMovingDot(),
                        // Icons
                        Positioned(
                          left: 0,
                          child: _buildAnimatedIcon(Icons.directions_bike_rounded, "figgy"),
                        ),
                        Positioned(
                          right: 0,
                          child: _buildAnimatedIcon(Icons.location_on_rounded, "Maps", isGreen: true),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    'Redirecting to $name...',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      decoration: TextDecoration.none,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Connecting your Figgy Shield',
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.none,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    // 2. Wait for a short duration to simulate "connecting"
    await Future.delayed(const Duration(milliseconds: 2500));

    // 3. Launch Google Maps
    final url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }

    // 4. Close the loading screen
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _handleSendMessage(String text) async {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true));
      _isTyping = true;
      _chatController.clear();
    });

    try {
      final response = await http.post(
        Uri.parse('http://localhost:3001/api/ask'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'message': text,
          'conversationHistory': _messages.map((m) => {
            'role': m.isUser ? 'user' : 'assistant',
            'content': m.text,
          }).toList(),
        }),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _messages.add(ChatMessage(text: data['reply'], isUser: false));
          _isTyping = false;
        });
      } else {
        throw Exception('Server error');
      }
    } catch (e) {
      setState(() {
        _messages.add(ChatMessage(text: "Sorry, I'm having trouble connecting to the AI server. Is it running on port 3001?", isUser: false));
        _isTyping = false;
      });
    }
  }

  Widget _buildAIMessage(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AI Assistant',
            style: TextStyle(
              color: Color(0xFF4B5563),
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 15,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserMessage(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 32),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFEFF6FF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFBFDBFE)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF1E3A8A),
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestionChip(String text) {
    return InkWell(
      onTap: () => _handleSendMessage(text),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFD1D5DB)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: const TextStyle(
                color: Color(0xFF1D4ED8),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.arrow_outward, color: Color(0xFF1D4ED8), size: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildChatInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFFF3F4F6),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFD1D5DB)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _chatController,
                      onSubmitted: _handleSendMessage,
                      decoration: const InputDecoration(
                        hintText: 'Type your question...',
                        hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          InkWell(
            onTap: () => _handleSendMessage(_chatController.text),
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF1D4ED8),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Ask',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---- RADAR UI COMPONENTS ----
  Widget _buildRadarMap() {
    return Container(
      height: 450, // Slightly taller for the full grid view
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFE5E5E5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: const MapOptions(
              initialCenter: LatLng(13.0418, 80.2341),
              initialZoom: 12.8,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
                userAgentPackageName: 'com.figgy.app',
                maxZoom: 19,
              ),
              // Optional: Add a labels layer on top of satellite
              TileLayer(
                urlTemplate: 'https://{s}.basemaps.cartocdn.com/light_only_labels/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
              ),
              // Hexagonal Grid Layer
              PolygonLayer(
                polygons: _generateHexGrid(),
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: const LatLng(13.0350, 80.2480),
                    width: 80,
                    height: 80,
                    child: _buildPremiumMarker('You', const Color(0xFF3B82F6), Icons.person_pin_circle_rounded),
                  ),
                  // Area Labels
                  _buildAreaLabel(const LatLng(13.0418, 80.2150), 'T Nagar'),
                  _buildAreaLabel(const LatLng(13.0550, 80.2380), 'Nungambakkam'),
                  _buildAreaLabel(const LatLng(13.0650, 80.2500), 'Vadapalani'),
                  _buildAreaLabel(const LatLng(13.0150, 80.2450), 'Guindy'),
                  _buildAreaLabel(const LatLng(13.0000, 80.2650), 'Besant Nagar'),
                ],
              ),
            ],
          ),
          
          // Status Badge
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(color: Color(0xFF16A34A), shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 6),
                  const Text('Live', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          
          // Map Controls
          Positioned(
            top: 16,
            right: 16,
            child: Column(
              children: [
                _buildMapControlButton(Icons.add, () {
                  _mapController.move(_mapController.camera.center, _mapController.camera.zoom + 1);
                }),
                const SizedBox(height: 8),
                _buildMapControlButton(Icons.remove, () {
                  _mapController.move(_mapController.camera.center, _mapController.camera.zoom - 1);
                }),
                const SizedBox(height: 16),
                _buildMapControlButton(Icons.my_location_rounded, () {
                  _mapController.move(const LatLng(13.0350, 80.2480), 14.5);
                }, isPrimary: true),
              ],
            ),
          ),
          
          // Legend
          Positioned(
            bottom: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildLegendRow(const Color(0xFFEF4444), 'High Risk'),
                  const SizedBox(height: 6),
                  _buildLegendRow(const Color(0xFFF59E0B), 'Medium Risk'),
                  const SizedBox(height: 6),
                  _buildLegendRow(const Color(0xFFBBF7D0), 'Safe'),
                  const SizedBox(height: 6),
                  _buildLegendRow(const Color(0xFF22C55E), 'High Demand'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapControlButton(IconData icon, VoidCallback onPressed, {bool isPrimary = false}) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: isPrimary ? const Color(0xFF3B82F6) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          child: Icon(icon, color: isPrimary ? Colors.white : Colors.black87, size: 22),
        ),
      ),
    );
  }

  List<Polygon> _generateHexGrid() {
    final List<Polygon> hexes = [];
    final double radius = 0.006; // Size of hexagon in lat/lng units
    
    // Centers for different zones
    final centers = [
      // T Nagar - Red Zone (High Risk)
      {'center': const LatLng(13.040, 80.210), 'color': const Color(0xFFEF4444).withOpacity(0.7)},
      {'center': const LatLng(13.045, 80.215), 'color': const Color(0xFFEF4444).withOpacity(0.6)},
      {'center': const LatLng(13.035, 80.215), 'color': const Color(0xFFEF4444).withOpacity(0.6)},
      {'center': const LatLng(13.042, 80.205), 'color': const Color(0xFFEF4444).withOpacity(0.5)},
      
      // Nungambakkam - Orange (Medium Risk)
      {'center': const LatLng(13.055, 80.240), 'color': const Color(0xFFF59E0B).withOpacity(0.5)},
      {'center': const LatLng(13.050, 80.245), 'color': const Color(0xFFF59E0B).withOpacity(0.4)},
      {'center': const LatLng(13.060, 80.235), 'color': const Color(0xFFF59E0B).withOpacity(0.4)},
      
      // Adyar/Besant - Green (High Demand)
      {'center': const LatLng(13.010, 80.260), 'color': const Color(0xFF22C55E).withOpacity(0.6)},
      {'center': const LatLng(13.020, 80.270), 'color': const Color(0xFF22C55E).withOpacity(0.5)},
      {'center': const LatLng(13.000, 80.270), 'color': const Color(0xFF22C55E).withOpacity(0.5)},
      {'center': const LatLng(13.015, 80.265), 'color': const Color(0xFF22C55E).withOpacity(0.4)},
      
      // Vadapalani - Light Green (Safe)
      {'center': const LatLng(13.065, 80.255), 'color': const Color(0xFFBBF7D0).withOpacity(0.5)},
      {'center': const LatLng(13.070, 80.260), 'color': const Color(0xFFBBF7D0).withOpacity(0.4)},
    ];

    for (var zone in centers) {
      hexes.add(
        Polygon(
          points: _getHexPoints(zone['center'] as LatLng, radius),
          color: zone['color'] as Color,
          borderStrokeWidth: 1,
          borderColor: Colors.white.withOpacity(0.3),
          isFilled: true,
        ),
      );
      
      // Add neighbors to make it look like a grid
      final List<LatLng> neighbors = [
        LatLng((zone['center'] as LatLng).latitude + radius * 1.5, (zone['center'] as LatLng).longitude + radius * 0.866),
        LatLng((zone['center'] as LatLng).latitude + radius * 1.5, (zone['center'] as LatLng).longitude - radius * 0.866),
        LatLng((zone['center'] as LatLng).latitude, (zone['center'] as LatLng).longitude + radius * 1.732),
      ];
      
      for (var n in neighbors) {
         hexes.add(
          Polygon(
            points: _getHexPoints(n, radius),
            color: (zone['color'] as Color).withOpacity(0.3),
            borderStrokeWidth: 1,
            borderColor: Colors.white.withOpacity(0.2),
            isFilled: true,
          ),
        );
      }
    }
    return hexes;
  }

  List<LatLng> _getHexPoints(LatLng center, double radius) {
    const double hRatio = 0.866; // height to width ratio of hex
    return [
      LatLng(center.latitude + radius, center.longitude),
      LatLng(center.latitude + radius / 2, center.longitude + radius * hRatio),
      LatLng(center.latitude - radius / 2, center.longitude + radius * hRatio),
      LatLng(center.latitude - radius, center.longitude),
      LatLng(center.latitude - radius / 2, center.longitude - radius * hRatio),
      LatLng(center.latitude + radius / 2, center.longitude - radius * hRatio),
    ];
  }

  Marker _buildAreaLabel(LatLng point, String text) {
    return Marker(
      point: point,
      width: 120,
      height: 30,
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: Colors.black.withOpacity(0.7),
            fontWeight: FontWeight.w800,
            fontSize: 12,
            shadows: const [Shadow(color: Colors.white, blurRadius: 4)],
          ),
        ),
      ),
    );
  }

  Widget _buildPremiumMarker(String label, Color color, IconData icon) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 10),
          ),
        ),
      ],
    );
  }

  Widget _buildLegendRow(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF4B5563)),
        ),
      ],
    );
  }

  Widget _buildMapButton(IconData icon) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
        ],
      ),
      child: Icon(icon, color: Colors.black87, size: 20),
    );
  }

  Widget _buildAvoidCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFEF2F2), Color(0xFFFEE2E2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFEF4444).withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFECACA),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.warning_amber_rounded, color: Color(0xFFB91C1C), size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Avoid T Nagar right now',
                  style: TextStyle(color: Color(0xFF7F1D1D), fontWeight: FontWeight.w800, fontSize: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            "Heavy rain + road blocked by protest. Your earnings protection is ON — you won't lose money by staying away.",
            style: TextStyle(color: Color(0xFF991B1B), fontSize: 14, height: 1.5, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFB91C1C),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shield, color: Colors.white, size: 16),
                SizedBox(width: 6),
                Text('Protection active', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF0FDF4), Color(0xFFDCFCE7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF22C55E).withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFBBF7D0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.check_circle, color: Color(0xFF15803D), size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Go to Adyar — best place now',
                  style: TextStyle(color: Color(0xFF14532D), fontWeight: FontWeight.w800, fontSize: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Cricket match nearby. Lots of people need rides. Clear roads. Only 3.2 km from you.',
            style: TextStyle(color: Color(0xFF166534), fontSize: 14, height: 1.5, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white),
                  ),
                  child: const Column(
                    children: [
                      Text('+₹340', style: TextStyle(color: Color(0xFF166534), fontSize: 24, fontWeight: FontWeight.w900)),
                      SizedBox(height: 4),
                      Text('Extra earnings', style: TextStyle(color: Color(0xFF4B5563), fontSize: 12, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white),
                  ),
                  child: const Column(
                    children: [
                      Text('2.1×', style: TextStyle(color: Color(0xFF166534), fontSize: 24, fontWeight: FontWeight.w900)),
                      SizedBox(height: 4),
                      Text('High demand', style: TextStyle(color: Color(0xFF4B5563), fontSize: 12, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF16A34A).withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ]
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Take me to Adyar', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                SizedBox(width: 8),
                Icon(Icons.directions_bike_rounded, color: Colors.white, size: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhatsHappeningCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: const Color(0xFFF3F4F6), width: 1.5),
      ),
      child: Column(
        children: [
          _buildEnhancedInfoRow(
            icon: Icons.water_drop,
            iconBg: const Color(0xFFDBEAFE),
            iconColor: const Color(0xFF2563EB),
            title: 'Very heavy rain',
            subtitle: 'T Nagar area',
          ),
          const Padding(
            padding: EdgeInsets.only(left: 20.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(height: 16, child: VerticalDivider(color: Color(0xFFE5E7EB), thickness: 2)),
            ),
          ),
          _buildEnhancedInfoRow(
            icon: Icons.block,
            iconBg: const Color(0xFFFEE2E2),
            iconColor: const Color(0xFFDC2626),
            title: 'Road blocked',
            subtitle: 'Police closed streets near MG Road',
          ),
          const Padding(
            padding: EdgeInsets.only(left: 20.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(height: 16, child: VerticalDivider(color: Color(0xFFE5E7EB), thickness: 2)),
            ),
          ),
          _buildEnhancedInfoRow(
            icon: Icons.air,
            iconBg: const Color(0xFFFEF3C7),
            iconColor: const Color(0xFFD97706),
            title: 'Unhealthy Air Quality',
            subtitle: 'Keep your window up',
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedInfoRow({required IconData icon, required Color iconBg, required Color iconColor, required String title, required String subtitle}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconBg,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}

class AnimatedMovingDot extends StatefulWidget {
  const AnimatedMovingDot({super.key});

  @override
  State<AnimatedMovingDot> createState() => _AnimatedMovingDotState();
}

class _AnimatedMovingDotState extends State<AnimatedMovingDot> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..repeat();
    _animation = Tween<double>(begin: -60, end: 60).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_animation.value, 0),
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(color: Color(0xFFEA580C), shape: BoxShape.circle),
          ),
        );
      },
    );
  }
}

Widget _buildAnimatedIcon(IconData icon, String label, {bool isGreen = false}) {
  final bool isFiggy = label == "figgy";
  
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        padding: EdgeInsets.all(isFiggy ? 8 : 12),
        decoration: BoxDecoration(
          color: isGreen ? const Color(0xFFDCFCE7) : (isFiggy ? Colors.white : const Color(0xFFFEF0E6)),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: (isGreen ? Colors.green : (isFiggy ? const Color(0xFFEA580C) : Colors.orange)).withOpacity(0.2),
              blurRadius: 15,
              spreadRadius: 5,
            )
          ],
          border: isFiggy ? Border.all(color: const Color(0xFFEA580C).withOpacity(0.3), width: 1) : null,
        ),
        child: isFiggy 
          ? const PulsingTextLogo()
          : Icon(icon, color: isGreen ? Colors.green : Colors.orange, size: 32),
      ),
      const SizedBox(height: 8),
      if (!isFiggy)
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.w800,
            decoration: TextDecoration.none,
            fontFamily: 'Inter',
          ),
        ),
    ],
  );
}

class PulsingTextLogo extends StatefulWidget {
  const PulsingTextLogo({super.key});

  @override
  State<PulsingTextLogo> createState() => _PulsingTextLogoState();
}

class _PulsingTextLogoState extends State<PulsingTextLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..repeat(reverse: true);
    _animation = Tween<double>(begin: 1.0, end: 1.1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: const Text(
        'figgy',
        style: TextStyle(
          color: Color(0xFFEA580C),
          fontSize: 16,
          fontWeight: FontWeight.w900,
          decoration: TextDecoration.none,
          fontFamily: 'Inter',
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
