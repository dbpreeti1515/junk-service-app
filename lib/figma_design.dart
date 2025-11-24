import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

/// High-fidelity coffee detail screen inspired by the linked Figma concept.
/// Presents a premium item card with interactive size, milk and sugar
/// selections plus a quantity-aware CTA bar.
class CoffeeDetailScreen extends StatefulWidget {
  const CoffeeDetailScreen({super.key});

  @override
  State<CoffeeDetailScreen> createState() => _CoffeeDetailScreenState();
}

class _CoffeeDetailScreenState extends State<CoffeeDetailScreen> {
  final List<String> _sizes = ['S', 'M', 'L'];
  final List<String> _milkOptions = ['Oat Milk', 'Almond', 'Soy'];
  final List<String> _sweetness = ['No Sugar', 'Light', 'Regular', 'Sweet'];

  int _selectedSize = 1;
  int _selectedMilk = 0;
  int _selectedSweetness = 2;
  int _quantity = 1;
  bool _iced = true;

  double get _basePrice => 4.80;

  double get _sizeMultiplier => switch (_sizes[_selectedSize]) {
        'S' => 0.0,
        'M' => 0.7,
        'L' => 1.25,
        _ => 0.0,
      };

  double get _milkUpcharge => _selectedMilk == 0 ? 0.4 : 0.6;

  double get _price =>
      ((_basePrice + _sizeMultiplier + _milkUpcharge) * _quantity)
          .clamp(0, double.infinity);

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F3EF),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: media.size.height * .48,
              child: Stack(
                children: [
                  Positioned.fill(child: _buildHeroBackground()),
                  Positioned.fill(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildAppBar(context),
                        const Spacer(),
                        _buildHeroImage(),
                        const SizedBox(height: 18),
                        _buildHeroMeta(theme),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
                ),
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 26, vertical: 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Customize your drink',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF271E16),
                        ),
                      ),
                      const SizedBox(height: 18),
                      _buildSegmentHeader('Size'),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 14,
                        runSpacing: 12,
                        children: List.generate(
                          _sizes.length,
                          (index) => _ChoiceToken(
                            label: _sizes[index],
                            isSelected: _selectedSize == index,
                            onTap: () {
                              setState(() {
                                _selectedSize = index;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSegmentHeader('Milk'),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: List.generate(
                          _milkOptions.length,
                          (index) => _ChoiceToken(
                            label: _milkOptions[index],
                            isSelected: _selectedMilk == index,
                            pill: true,
                            onTap: () {
                              setState(() {
                                _selectedMilk = index;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSegmentHeader('Sweetness'),
                      const SizedBox(height: 16),
                      _buildSweetnessSlider(),
                      const SizedBox(height: 28),
                      _buildColdToggle(),
                      const SizedBox(height: 28),
                      _buildQuantityFooter(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      child: Row(
        children: [
          _blurredIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onPressed: () {
              Navigator.of(context).maybePop();
            },
          ),
          const Spacer(),
          _blurredIconButton(
            icon: Icons.favorite_border_rounded,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _blurredIconButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        iconSize: 22,
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildHeroBackground() {
    return ShaderMask(
      shaderCallback: (rect) {
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF31261D), Color(0xFF1D140E)],
        ).createShader(rect);
      },
      blendMode: BlendMode.srcATop,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4D2C18),
              Color(0xFF2E1B10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroImage() {
    return Center(
      child: SizedBox(
        height: 220,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: 180,
              width: 180,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFCE7CC),
                    Color(0xFFECC295),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Transform.rotate(
              angle: -6 * math.pi / 180,
              child: Container(
                height: 220,
                width: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.25),
                      blurRadius: 32,
                      offset: const Offset(0, 18),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.network(
                  'https://images.unsplash.com/photo-1447933601403-0c6688de566e?auto=format&fit=crop&w=440&q=80',
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroMeta(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 18, color: Color(0xFFFFC06A)),
                    const SizedBox(width: 4),
                    Text(
                      '4.8',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '256 reviews',
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Caramel Cappuccino',
            style: GoogleFonts.playfairDisplay(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Velvety espresso with steamed milk, caramel drizzle '
            'and a whisper of vanilla foam.',
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(.78),
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF271E16),
      ),
    );
  }

  Widget _buildSweetnessSlider() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: const Color(0xFFF8F4EE),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(_sweetness.length, (index) {
              final label = _sweetness[index];
              final isCurrent = _selectedSweetness == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedSweetness = index;
                    });
                  },
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        height: 6,
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? AppColor.mainColor
                              : const Color(0xFFD6C9BC),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Opacity(
                        opacity: isCurrent ? 1 : 0.55,
                        child: Text(
                          label,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight:
                                isCurrent ? FontWeight.w600 : FontWeight.w500,
                            color: const Color(0xFF6B5646),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          Text(
            'Adjust how sweet you like it.',
            style: GoogleFonts.poppins(
              color: const Color(0xFF998475),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColdToggle() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: const Color(0xFFFEF9F4),
      ),
      child: Row(
        children: [
          _ToggleSwitch(
            isOn: _iced,
            onChanged: (value) {
              setState(() {
                _iced = value;
              });
            },
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _iced ? 'Iced Drink' : 'Serve Hot',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF271E16),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _iced
                      ? 'Brewed over ice, silky smooth and refreshing.'
                      : 'Steamed to perfection for a comforting warmth.',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: const Color(0xFF8C7463),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityFooter() {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: const Color(0xFFF8F4EE),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Row(
            children: [
              _actionIcon(
                icon: Icons.remove,
                onTap: () {
                  setState(() {
                    _quantity = math.max(1, _quantity - 1);
                  });
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '$_quantity',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF271E16),
                  ),
                ),
              ),
              _actionIcon(
                icon: Icons.add,
                onTap: () {
                  setState(() {
                    _quantity = math.min(9, _quantity + 1);
                  });
                },
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 22),
            ),
            onPressed: () {},
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.shopping_bag_outlined, color: Colors.white),
                const SizedBox(width: 12),
                Text(
                  'Add to cart · \$${_price.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _actionIcon({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 18, color: const Color(0xFF36271D)),
        ),
      ),
    );
  }
}

class _ChoiceToken extends StatelessWidget {
  const _ChoiceToken({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.pill = false,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool pill;

  @override
  Widget build(BuildContext context) {
    final background = isSelected
        ? AppColor.mainColor
        : const Color(0xFFF5EDE4);
    final foreground = isSelected ? Colors.white : const Color(0xFF6B5646);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: pill ? 18 : 22,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(pill ? 26 : 20),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: AppColor.mainColor.withOpacity(.35),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: foreground,
          ),
        ),
      ),
    );
  }
}

class _ToggleSwitch extends StatelessWidget {
  const _ToggleSwitch({
    required this.isOn,
    required this.onChanged,
  });

  final bool isOn;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isOn),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 58,
        height: 30,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color:
              isOn ? AppColor.mainColor : const Color(0xFFD4C7BB),
        ),
        child: Align(
          alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}



