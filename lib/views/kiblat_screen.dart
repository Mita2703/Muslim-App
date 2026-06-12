import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../core/constants/app_colors.dart';
import '../viewmodels/kiblat_viewmodel.dart';
import 'main_screen.dart';

class KiblatScreen extends StatelessWidget {
  const KiblatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<KiblatViewModel>(
      builder: (context, kiblatVM, child) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(context, kiblatVM),
                const SizedBox(height: 30),
                _buildCompass(kiblatVM),
                const SizedBox(height: 24),
                _buildDirectionInfo(kiblatVM),
                const SizedBox(height: 20),
                _buildCoordinatesCard(kiblatVM),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, KiblatViewModel kiblatVM) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0A5546), Color(0xFF0D6B58), Color(0xFF14967B)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
                  GestureDetector(
                onTap: () {
                  final mainScreenState = context.findAncestorStateOfType<MainScreenState>();
                  if (mainScreenState != null) {
                    mainScreenState.switchTab(0);
                  } else {
                    Navigator.pop(context);
                  }
                },
                child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Arah Kiblat',
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    kiblatVM.location,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Arahkan bagian atas perangkat ke arah panah kompas',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompass(KiblatViewModel kiblatVM) {
    return Center(
      child: SizedBox(
        width: 260,
        height: 260,
        child: CustomPaint(
          painter: CompassPainter(
            qiblaDirection: kiblatVM.qiblaDirection,
            compassHeading: kiblatVM.compassHeading,
          ),
          child: Center(
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDirectionInfo(KiblatViewModel kiblatVM) {
    return Column(
      children: [
        Text(
          '${kiblatVM.qiblaDirection.toStringAsFixed(1)}°',
          style: GoogleFonts.poppins(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        Text(
          kiblatVM.directionDescription,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Jarak ke Ka\'bah ≈ ${kiblatVM.distanceToKaaba.toStringAsFixed(0)} km',
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: AppColors.textLight,
          ),
        ),
      ],
    );
  }

  Widget _buildCoordinatesCard(KiblatViewModel kiblatVM) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              kiblatVM.formattedCoordinates,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CompassPainter extends CustomPainter {
  final double qiblaDirection;
  final double compassHeading;

  CompassPainter({required this.qiblaDirection, required this.compassHeading});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 20;

    // Outer circle
    canvas.drawCircle(
      center,
      radius + 10,
      Paint()
        ..color = Colors.grey.shade200
        ..style = PaintingStyle.fill,
    );

    // Inner circle
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill,
    );

    final compassOffset = compassHeading * pi / 180;

    // Draw degree marks
    for (int i = 0; i < 360; i += 5) {
      final angle = i * pi / 180 - pi / 2 - compassOffset;
      final isMain = i % 90 == 0;
      final isMedium = i % 30 == 0;
      final startR = isMain ? radius - 20 : isMedium ? radius - 12 : radius - 8;
      
      canvas.drawLine(
        Offset(center.dx + startR * cos(angle), center.dy + startR * sin(angle)),
        Offset(center.dx + radius * cos(angle), center.dy + radius * sin(angle)),
        Paint()
          ..color = isMain ? AppColors.textPrimary : Colors.grey.shade400
          ..strokeWidth = isMain ? 2 : 1,
      );
    }

    // Draw N, S, E, W labels
    final directions = {'U': 0, 'T': 90, 'S': 180, 'B': 270};
    directions.forEach((label, degree) {
      final angle = degree * pi / 180 - pi / 2 - compassOffset;
      final labelRadius = radius - 30;
      final textPainter = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: label == 'U' ? Colors.red : AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          center.dx + labelRadius * cos(angle) - textPainter.width / 2,
          center.dy + labelRadius * sin(angle) - textPainter.height / 2,
        ),
      );
    });

    // Draw qibla direction arrow
    final qiblaAngle = qiblaDirection * pi / 180 - pi / 2 - compassOffset;
    final arrowLength = radius - 40;
    
    final arrowPath = Path();
    final arrowTip = Offset(
      center.dx + arrowLength * cos(qiblaAngle),
      center.dy + arrowLength * sin(qiblaAngle),
    );
    
    final arrowLeft = Offset(
      center.dx + 15 * cos(qiblaAngle - pi / 2),
      center.dy + 15 * sin(qiblaAngle - pi / 2),
    );
    
    final arrowRight = Offset(
      center.dx + 15 * cos(qiblaAngle + pi / 2),
      center.dy + 15 * sin(qiblaAngle + pi / 2),
    );

    arrowPath.moveTo(arrowTip.dx, arrowTip.dy);
    arrowPath.lineTo(arrowLeft.dx, arrowLeft.dy);
    arrowPath.lineTo(center.dx, center.dy);
    arrowPath.lineTo(arrowRight.dx, arrowRight.dy);
    arrowPath.close();

    canvas.drawPath(
      arrowPath,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.fill,
    );

    // Kaaba icon at tip
    final kaabaRect = Rect.fromCenter(center: arrowTip, width: 20, height: 20);
    canvas.drawRect(
      kaabaRect,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CompassPainter oldDelegate) {
    return oldDelegate.qiblaDirection != qiblaDirection || 
           oldDelegate.compassHeading != compassHeading;
  }
}
