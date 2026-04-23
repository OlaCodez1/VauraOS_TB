import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const VauraOSShell());
}

class VauraOSShell extends StatelessWidget {
  const VauraOSShell({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
      home: const Scaffold(
        backgroundColor: Colors.transparent,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: VauraTaskbar(),
        ),
      ),
    );
  }
}

class VauraTaskbar extends StatelessWidget {
  const VauraTaskbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      margin: const EdgeInsets.all(8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: const Row(
              children: [
                // LEFT: Launcher
                Icon(Icons.blur_circular, color: Colors.cyanAccent, size: 32),
                SizedBox(width: 20),

                // CENTER: Pinned Apps
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _AnimatedAppIcon(icon: Icons.web_rounded),
                      _AnimatedAppIcon(icon: Icons.terminal_rounded),
                      _AnimatedAppIcon(icon: Icons.folder_open_rounded),
                      _AnimatedAppIcon(icon: Icons.chat_bubble_outline),
                    ],
                  ),
                ),

                // RIGHT: System Tray
                SystemTray(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedAppIcon extends StatefulWidget {
  final IconData icon;
  const _AnimatedAppIcon({required this.icon});

  @override
  State<_AnimatedAppIcon> createState() => _AnimatedAppIconState();
}

class _AnimatedAppIconState extends State<_AnimatedAppIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.25 : 1.0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.elasticOut,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          child: const Icon(Icons.web_rounded, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}

class SystemTray extends StatelessWidget {
  const SystemTray({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.wifi, size: 18, color: Colors.white70),
        const SizedBox(width: 10),
        const Icon(Icons.battery_std, size: 18, color: Colors.white70),
        const SizedBox(width: 15),
        Text(
          "${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
