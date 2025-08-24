import 'package:flutter/material.dart';

class ErrorScreen extends StatefulWidget {
  static const String route = '/error';
  final String errorMessage, errorDescription, label;
  final VoidCallback? onRetry;

  const ErrorScreen({
    super.key,
    this.errorMessage = "Oops! Something went wrong...",
    this.errorDescription = "We encountered an issue. Please try again.",
    this.onRetry,
    this.label = "Retry",
  });

  @override
  ErrorScreenState createState() => ErrorScreenState();
}

class ErrorScreenState extends State<ErrorScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _rotationAnimation;
  bool _isPulsing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    // Start fade animation
    _controller.forward();

    // Pulse animation loop
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isPulsing = !_isPulsing;
      });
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
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF4B5EAA), Color(0xFF374151)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Animated Error Icon
                    RotationTransition(
                      turns: _rotationAnimation,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 1000),
                        width: _isPulsing ? 100 : 120,
                        height: _isPulsing ? 100 : 120,
                        child: const Icon(
                          Icons.error_outline,
                          size: 80,
                          color: Colors.white,
                        ),
                        onEnd: () {
                          setState(() {
                            _isPulsing = !_isPulsing;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Error Message
                    Text(
                      widget.errorMessage,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    // Error Description
                    Text(
                      widget.errorDescription,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    // Retry Button
                    FilledButton(
                      onPressed: widget.onRetry,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 8,
                        shadowColor: Colors.black26,
                      ),
                      child: Text(
                        widget.label,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
