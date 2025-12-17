import 'package:flutter/material.dart';

// --- IMPORT CÁC BÀI TẬP ---
import 'guide_to_layout.dart';
import 'my_class.dart';
import 'my_place.dart';
import 'my_home_page.dart';
import 'doi_mau.dart';
import 'CountdownTimer.dart';
import 'dangky.dart';
import 'dem_so.dart';
import 'my_product.dart';
import 'form_dangnhap.dart';
import 'dang_nhap.dart';
import 'TonThatThanhProfile.dart';
import 'new_list_page.dart';

/// ================================
/// MAP DANH SÁCH BÀI TẬP
/// ================================
final Map<String, Widget> assignmentWidgets = {
  'Hello World': const MyHomePage(),
  'Layout': const GuideToLayout(),
  'My Class': const MyClass(),
  'My Place': const MyPlace(),
  'Đổi Màu Nền': const ColorChanger(),
  'Đếm Số': const CountNumber(),
  'Đếm Thời Gian': const CountdownTimer(),
  'Đăng Ký': const Register(),
  'Form Đăng Nhập': Login(),
  'Cửa Hàng': const MyProduct(),
  'Tin Tức': const NewsListPage(),
  'Đăng Nhập API': LoginAPI(),
};

/// ================================
/// WIDGET CHÍNH: TON THAT THANH
/// ================================
class TonThatThanh extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const TonThatThanh({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<TonThatThanh> createState() => _TonThatThanhState();
}

class _TonThatThanhState extends State<TonThatThanh> {
  String _selectedKey = 'Trang Chủ';

  void _selectPage(String key) {
    setState(() => _selectedKey = key);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final bool isHome = _selectedKey == 'Trang Chủ';

    // --- CẤU HÌNH MÀU SẮC THEO YÊU CẦU ---
    // Nền: Trắng (Sáng) / Đen (Tối)
    final Color bgColor = widget.isDark
        ? const Color(0xFF121212)
        : Colors.white;

    // Màu chủ đạo: Xanh lá cây (Sáng) / Xanh lá nhạt hơn (Tối để dễ nhìn)
    final Color primaryGreen = widget.isDark
        ? const Color(0xFF81C784)
        : const Color(0xFF2E7D32);

    // Màu chữ trên nền chính
    final Color onPrimary = widget.isDark ? Colors.black : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: _buildAppBar(isHome, primaryGreen, onPrimary),
      drawer: _buildDrawer(primaryGreen, bgColor),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, anim) =>
            FadeTransition(opacity: anim, child: child),
        child: Container(
          key: ValueKey(_selectedKey),
          padding: const EdgeInsets.all(16),
          child: _selectedKey == 'Trang Chủ'
              ? const MyProfile()
              : assignmentWidgets[_selectedKey] ?? const SizedBox(),
        ),
      ),
    );
  }

  /// ================================
  /// APP BAR
  /// ================================
  PreferredSizeWidget _buildAppBar(
    bool isHome,
    Color primaryColor,
    Color textColor,
  ) {
    return AppBar(
      elevation: 0,
      centerTitle: true,
      backgroundColor: primaryColor,
      title: Text(
        isHome ? 'TÔN THẤT THÀNH' : _selectedKey.toUpperCase(),
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          letterSpacing: 1.2,
          color: textColor,
        ),
      ),
      leading: isHome
          ? Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu_open_rounded, color: textColor),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            )
          : IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: textColor,
                size: 20,
              ),
              onPressed: () => setState(() => _selectedKey = 'Trang Chủ'),
            ),
      actions: [
        IconButton(
          icon: Icon(
            widget.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            color: textColor,
          ),
          onPressed: widget.onToggleTheme,
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  /// ================================
  /// DRAWER
  /// ================================
  Widget _buildDrawer(Color primaryColor, Color drawerBg) {
    final Color itemTextColor = widget.isDark ? Colors.white70 : Colors.black87;

    return Drawer(
      width: 280,
      backgroundColor: drawerBg,
      child: Column(
        children: [
          _buildDrawerHeader(primaryColor),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
              children: [
                _drawerItem(
                  icon:
                      Icons.folder_shared_rounded, // Icon Folder cho Trang chủ
                  title: 'Trang Chủ',
                  activeColor: primaryColor,
                  selected: _selectedKey == 'Trang Chủ',
                  onTap: () => _selectPage('Trang Chủ'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 0, 8),
                  child: Text(
                    'THƯ MỤC BÀI TẬP',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: primaryColor.withOpacity(0.7),
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
                ...assignmentWidgets.keys.map(
                  (key) => _drawerItem(
                    icon: Icons.folder_outlined, // Thay đổi thành Icon Folder
                    title: key,
                    activeColor: primaryColor,
                    selected: _selectedKey == key,
                    onTap: () => _selectPage(key),
                  ),
                ),
              ],
            ),
          ),
          Divider(color: primaryColor.withOpacity(0.1)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Text(
              'FLUTTER PROJECT • 2024',
              style: TextStyle(
                fontSize: 10,
                color: primaryColor.withOpacity(0.5),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(Color primaryColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 30),
      color: primaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Colors.white24,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 35,
              backgroundImage: AssetImage('assets/images/avt..jpg'),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'TÔN THẤT THÀNH',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'ID: 22T1020436',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  /// ================================
  /// DRAWER ITEM
  /// ================================
  Widget _drawerItem({
    required IconData icon,
    required String title,
    required bool selected,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    final Color textColor = widget.isDark ? Colors.white : Colors.black87;

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        onTap: onTap,
        selected: selected,
        selectedTileColor: activeColor.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        leading: Icon(
          selected ? Icons.folder_open_rounded : icon, // Đổi icon khi chọn
          size: 22,
          color: selected ? activeColor : activeColor.withOpacity(0.5),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: selected ? FontWeight.bold : FontWeight.w500,
            color: selected ? activeColor : textColor,
          ),
        ),
        trailing: selected
            ? Icon(
                Icons.check_circle_outline_rounded,
                size: 16,
                color: activeColor,
              )
            : null,
      ),
    );
  }
}
