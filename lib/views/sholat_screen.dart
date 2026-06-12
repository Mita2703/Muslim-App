import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../viewmodels/prayer_viewmodel.dart';
import 'main_screen.dart';

class SholatScreen extends StatelessWidget {
  const SholatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PrayerViewModel>(
      builder: (context, prayerVM, child) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: prayerVM.isLoading
              ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildHeader(context, prayerVM),
                      const SizedBox(height: 20),
                      _buildPrayerList(prayerVM),
                      const SizedBox(height: 20),
                      _buildNotificationSettings(context, prayerVM),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, PrayerViewModel prayerVM) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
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
                    'Jadwal Sholat',
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${prayerVM.schedule?.date ?? ''} · ${prayerVM.schedule?.hijriDate ?? ''}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on, color: Colors.red, size: 16),
                const SizedBox(width: 4),
                Text(
                  prayerVM.schedule?.location ?? 'Bekasi, Jawa Barat',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerList(PrayerViewModel prayerVM) {
    if (prayerVM.schedule == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: prayerVM.schedule!.prayers.map((prayer) {
            return _buildPrayerTile(prayer);
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildPrayerTile(prayer) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: prayer.isCurrentPrayer ? AppColors.primarySurface : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Text(
            prayer.icon,
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              children: [
                Text(
                  prayer.name,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: prayer.isCurrentPrayer ? FontWeight.w600 : FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (prayer.isCurrentPrayer) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Sekarang',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Text(
            prayer.time,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationSettings(BuildContext context, PrayerViewModel prayerVM) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pengaturan Notifikasi',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            _buildSettingRow(
              'Notifikasi adzan',
              trailing: Switch(
                value: prayerVM.notificationEnabled,
                onChanged: (value) => prayerVM.toggleNotification(value),
                activeColor: AppColors.primary,
              ),
            ),
            const Divider(height: 24),
            _buildSettingRow(
              'Suara adzan',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    prayerVM.selectedSound,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.textLight),
                ],
              ),
              onTap: () => _showSoundPicker(context, prayerVM),
            ),
            const Divider(height: 24),
            _buildSettingRow(
              'Metode hitung',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    prayerVM.calculationMethod,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.textLight),
                ],
              ),
              onTap: () => _showMethodPicker(context, prayerVM),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingRow(String label, {Widget? trailing, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColors.textPrimary,
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  void _showSoundPicker(BuildContext context, PrayerViewModel prayerVM) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pilih Suara Adzan', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            ...['Makkah', 'Madinah', 'Al-Aqsa', 'Default'].map((sound) => ListTile(
              title: Text(sound, style: GoogleFonts.poppins()),
              trailing: prayerVM.selectedSound == sound 
                  ? const Icon(Icons.check_circle, color: AppColors.primary)
                  : null,
              onTap: () {
                prayerVM.setSound(sound);
                Navigator.pop(context);
              },
            )),
          ],
        ),
      ),
    );
  }

  void _showMethodPicker(BuildContext context, PrayerViewModel prayerVM) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pilih Metode Hitung', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            ...['Kemenag RI', 'MWL', 'ISNA', 'Egypt'].map((method) => ListTile(
              title: Text(method, style: GoogleFonts.poppins()),
              trailing: prayerVM.calculationMethod == method 
                  ? const Icon(Icons.check_circle, color: AppColors.primary)
                  : null,
              onTap: () {
                prayerVM.setCalculationMethod(method);
                Navigator.pop(context);
              },
            )),
          ],
        ),
      ),
    );
  }
}
