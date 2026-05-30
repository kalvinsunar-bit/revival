import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

class GiveScreen extends StatefulWidget {
  const GiveScreen({super.key});

  @override
  State<GiveScreen> createState() => _GiveScreenState();
}

class _GiveScreenState extends State<GiveScreen> {
  int _selectedAmount = 50;
  final List<int> _presets = [10, 25, 50, 100, 250, 500];
  final TextEditingController _customController = TextEditingController();
  String _selectedFund = 'General Fund';
  final List<String> _funds = ['General Fund', 'Building Fund', 'Missions', 'Youth Ministry', 'Media Ministry'];

  void _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GIVE')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGivingHeader(),
            const SizedBox(height: 24),
            _buildAmountSelector(),
            const SizedBox(height: 20),
            _buildFundSelector(),
            const SizedBox(height: 24),
            _buildGiveButton(),
            const SizedBox(height: 24),
            _buildAlternativeMethods(),
            const SizedBox(height: 24),
            _buildWhyGive(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildGivingHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.secondaryColor, Color(0xFFB03040)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Icon(Icons.favorite, color: Colors.white, size: 36),
          SizedBox(height: 12),
          Text(
            'Give to the Kingdom',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            '"Each of you should give what you have decided in your heart to give, not reluctantly or under compulsion, for God loves a cheerful giver." — 2 Cor 9:7',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Amount', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.2,
          ),
          itemCount: _presets.length,
          itemBuilder: (context, index) {
            final amount = _presets[index];
            final selected = _selectedAmount == amount;
            return GestureDetector(
              onTap: () => setState(() {
                _selectedAmount = amount;
                _customController.clear();
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: selected ? AppTheme.secondaryColor : AppTheme.cardColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selected ? AppTheme.secondaryColor : Colors.white24,
                  ),
                ),
                child: Center(
                  child: Text(
                    '\$$amount',
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.white60,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _customController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          onChanged: (val) {
            final parsed = int.tryParse(val);
            if (parsed != null) setState(() => _selectedAmount = parsed);
          },
          decoration: InputDecoration(
            hintText: 'Or enter custom amount...',
            hintStyle: const TextStyle(color: Colors.white38),
            prefixText: '\$  ',
            prefixStyle: const TextStyle(color: Colors.white60, fontSize: 16),
            filled: true,
            fillColor: AppTheme.cardColor,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  Widget _buildFundSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Giving Fund', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedFund,
              dropdownColor: AppTheme.cardColor,
              isExpanded: true,
              style: const TextStyle(color: Colors.white),
              iconEnabledColor: Colors.white54,
              items: _funds.map((f) => DropdownMenuItem(value: f, child: Text(f))).toList(),
              onChanged: (val) => setState(() => _selectedFund = val!),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGiveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => _launchURL('https://revivaltv.org/give'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.secondaryColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(
          'Give \$$_selectedAmount to $_selectedFund',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildAlternativeMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Other Giving Methods', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _methodTile(Icons.account_balance, 'Bank Transfer', 'Account: 1234567890 • Revival Church', () {}),
        _methodTile(Icons.mobile_friendly, 'Mobile Money', 'Send to: +1 234 567 8900', () {}),
        _methodTile(Icons.mail_outline, 'By Mail', 'P.O. Box 123, Revival City, RC 00100', () {}),
      ],
    );
  }

  Widget _methodTile(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppTheme.cardColor, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppTheme.secondaryColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppTheme.secondaryColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhyGive() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accentColor.withOpacity(0.3)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Why We Give', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          _BulletPoint('Spread the Gospel through media & broadcasting'),
          _BulletPoint('Support missionaries around the world'),
          _BulletPoint('Maintain our facilities and outreach programs'),
          _BulletPoint('Help the vulnerable in our community'),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _customController.dispose();
    super.dispose();
  }
}

class _BulletPoint extends StatelessWidget {
  final String text;
  const _BulletPoint(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: AppTheme.accentColor, size: 16),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 13))),
        ],
      ),
    );
  }
}
