import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../common/custom_button.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onExplorePressed;
  
  const HeroSection({
    super.key,
    this.onExplorePressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor,
            AppTheme.secondaryColor,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Background Pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: CustomPaint(
                painter: _PatternPainter(),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingXLarge),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bireysel Eğitimler\nBaşladı!',
                  style: AppTheme.heroTextStyle.copyWith(
                    fontSize: 28,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Kariyerinize değer katacak eğitimler şimdi online! Bireysel eğitim fırsatlarını kaçırmayın, hemen kayıt olun.',
                  style: AppTheme.bodyLargeTextStyle.copyWith(
                    color: AppTheme.textColorLight,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingLarge),
                CustomButton(
                  text: 'Eğitimleri İncele',
                  onPressed: onExplorePressed,
                  backgroundColor: AppTheme.textColorLight,
                  textColor: AppTheme.primaryColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    // Draw diagonal lines
    for (int i = 0; i < 20; i++) {
      canvas.drawLine(
        Offset(i * 50.0, 0),
        Offset(i * 50.0 + size.height, size.height),
        paint,
      );
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

