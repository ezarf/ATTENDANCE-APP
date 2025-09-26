import 'package:flutter/material.dart';
import 'attendance_screen.dart';
import 'attendance_history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  bool _isLoading = true;
  String _firebaseStatus = "Initializing...";
  Color _firebaseStatusColor = Colors.orange;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);
    _init();
  }

  Future<void> _init() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isLoading = false;
      _firebaseStatus = "Online";
      _firebaseStatusColor = Colors.greenAccent;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Colors.cyanAccent, Colors.purpleAccent],
          ).createShader(bounds),
          child: const Text(
            "",
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.sync, color: Colors.white70),
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2), Color(0xFF00DBDE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 600),
          child: _isLoading ? _buildLoading() : _buildDashboard(),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Center(
      child: RotationTransition(
        turns: _controller,
        child: const Icon(Icons.face, size: 90, color: Colors.white),
      ),
    );
  }

  Widget _buildDashboard() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _glassCard(
          child: Column(
            children: const [
              Text("Welcome ezar ",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              SizedBox(height: 8),
              Text(
                "",
                style: TextStyle(color: Colors.white70, fontSize: 15),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),

        // Circular action buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _circleButton("Check In", Icons.login, Colors.greenAccent, () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          const AttendanceScreen(mode: AttendanceMode.checkIn)));
            }),
            _circleButton("Check Out", Icons.logout, Colors.redAccent, () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          const AttendanceScreen(mode: AttendanceMode.checkOut)));
            }),
          ],
        ),

        const SizedBox(height: 25),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _circleButton("History", Icons.history, Colors.blueAccent, () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const AttendanceHistoryScreen()));
            }),
            _circleButton("Settings", Icons.settings, Colors.purpleAccent, () {
              //
            }),
          ],
        ),

        const SizedBox(height: 35),

        // Status pill card
        _glassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("📡 System Status",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              const SizedBox(height: 14),
              _statusRow("Firebase", _firebaseStatus, _firebaseStatusColor),
              _statusRow("Camera", "Ready", Colors.greenAccent),
              _statusRow("ML Kit", "Ready", Colors.greenAccent),
            ],
          ),
        ),
      ],
    );
  }

  Widget _glassCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(
              color: Colors.cyanAccent.withOpacity(0.2),
              blurRadius: 25,
              spreadRadius: 1),
        ],
      ),
      child: child,
    );
  }

  Widget _circleButton(
      String title, IconData icon, Color glow, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [glow.withOpacity(0.9), glow.withOpacity(0.4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                    color: glow.withOpacity(0.6),
                    blurRadius: 20,
                    spreadRadius: 2),
              ],
            ),
            child: Icon(icon, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 10),
          Text(title,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white)),
        ],
      ),
    );
  }

  Widget _statusRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 14)),
          Text(value,
              style: TextStyle(
                  color: color, fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }
}
