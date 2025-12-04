import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

// ------------------ HOME SCREEN ------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _userName;

  @override
  void initState() {
    super.initState();
    final User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _userName = user.displayName ?? user.email;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            width: double.infinity,
            height: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(color: Color(0xFFF5F5F5)),
            child: Stack(
                children: [
                // ---------------- MAIN SCROLL AREA ----------------
                Positioned.fill(
                top: 52,
                bottom: 0,
                child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          _buildTopSection(),
                      const SizedBox(height: 20),
                            // ---------------- SPECIAL OFFERS ----------------
                            _buildSpecialOffers(),
                            const SizedBox(height: 20),

                            // ---------------- SERVICES GRID ----------------
                            _buildServicesList(),
                            const SizedBox(height: 20),

                            // ---------------- MOST MONTHLY ----------------
                            _buildMostMonthly(),
                            const SizedBox(height: 20),

                            // ---------------- SALONS NEAR YOU ----------------
                            _buildSalonsNearYou(),

                            const SizedBox(height: 40),
                          ],
                      ),
                    ),
                ),
                ),

                  // ---------------- FAKE STATUS BAR ----------------
                  Positioned(
                    left: 0,
                    top: 0,
                    right: 0,
                    child: Container(
                      height: 52,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF5F5F5),
                      ),
                    ),
                  ),
                ],
            ),
        ),
    );
  }

  // ============================================================
  // ===================== TOP SECTION =========================
  // ============================================================

  Widget _buildTopSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting + Notification
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hello, Welcome 👋',
                    style: TextStyle(
                      color: Color(0xFF7B7D87),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _userName ?? 'Guest',
                    style: const TextStyle(
                      color: Color(0xFF313235),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              // Notification icon with better shadow
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                child: const Icon(Icons.notifications_outlined, size: 24),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // ---------------- SEARCH BAR ----------------
          Container(
            width: double.infinity,
            height: 58,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF0F1),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: const [
                Icon(Icons.search, color: Color(0xFFB8BCC1), size: 24),
                SizedBox(width: 12),
                Text(
                  'Search services, salons...',
                  style: TextStyle(
                    color: Color(0xFFB8BCC1),
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ===================== SPECIAL OFFERS ========================
  // ============================================================

  Widget _buildSpecialOffers() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Special Offers',
            style: TextStyle(
              color: Color(0xFF313235),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Horizontal Banner
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              // Banner 1 – upgraded overlay
              _buildOfferBanner(
                image:
                "https://images.unsplash.com/photo-1604654894610-df63bc536371?w=500&q=80",
                percent: "20%",
              ),
              const SizedBox(width: 12),
              _buildOfferBanner(
                image:
                "https://images.unsplash.com/photo-1522337660859-02fbefca4702?w=500&q=80",
                percent: "15%",
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _indicator(active: true),
            const SizedBox(width: 8),
            _indicator(),
            const SizedBox(width: 8),
            _indicator(),
          ],
        ),
      ],
    );
  }

  // ---------------- Banner Card -------------------
  Widget _buildOfferBanner({required String image, required String percent}) {
    return Container(
      width: 284,
      height: 166,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: NetworkImage(image), fit: BoxFit.cover),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              Colors.pinkAccent.withOpacity(0.90),
              Colors.pinkAccent.withOpacity(0.5),
              Colors.pinkAccent.withOpacity(0.0),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20, top: 40),
          child: Text(
            percent,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 52,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // Indicator dot
  Widget _indicator({bool active = false}) {
    return Container(
      width: active ? 30 : 10,
      height: 8,
      decoration: BoxDecoration(
        color: active ? const Color(0xFFF25278) : const Color(0xFFE0E2E5),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  // ============================================================
  // ======================= SERVICES ============================
  // ============================================================

  Widget _buildServicesList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Services',
                style: TextStyle(
                  color: Color(0xFF313235),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'See all',
                style: TextStyle(
                  color: Color(0xFFDE2057),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildServiceItem('Nails', Icons.spa),
              _buildServiceItem('Eye', Icons.visibility),
              _buildServiceItem('Facial', Icons.face),
              _buildServiceItem('Hair Cut', Icons.content_cut),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(String label, IconData icon) {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, color: const Color(0xFFF25278), size: 32),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  // ============================================================
  // ===================== MOST MONTHLY ==========================
  // ============================================================

  Widget _buildMostMonthly() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Most Monthly',
                style: TextStyle(
                  color: Color(0xFF313235),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'See all',
                style: TextStyle(
                  color: Color(0xFFDE2057),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 16),
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildProductCard(
                'Hot Style A.01',
                'Honey Salon',
                '6,4',
                '7,2',
                "https://images.unsplash.com/photo-1632922267756-9b71242b1592?w=500&q=80",
              ),
              const SizedBox(width: 12),
              _buildProductCard(
                'Nail Polish',
                'Honey Salon',
                '6,4',
                '7,2',
                "https://images.unsplash.com/photo-1519014816548-bf5fe059e98b?w=500&q=80",
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------- PRODUCT CARD -------------------
  Widget _buildProductCard(
      String title, String salon, String price, String oldPrice, String imgUrl) {
    return Container(
      width: 168,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F7),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imgUrl,
                  width: 152,
                  height: 152,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 14,
                  child: Icon(
                    Icons.favorite_border,
                    size: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                salon,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const Text(
                '1,9k',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),

          const SizedBox(height: 4),

          Row(
            children: [
              Text(
                '\$$price',
                style: const TextStyle(
                  color: Color(0xFFF25278),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '\$$oldPrice',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  // ============================================================
  // ==================== SALONS NEAR YOU ========================
  // ============================================================

  Widget _buildSalonsNearYou() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Salons Near You',
                style: TextStyle(
                  color: Color(0xFF313235),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'See all',
                style: TextStyle(
                  color: Color(0xFFDE2057),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Main Salon Card
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE0E2E5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.network(
                    "https://images.unsplash.com/photo-1560066984-138dadb4c035?w=500&q=80",
                    height: 166,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title + Save icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Honey Salon - State',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Icon(Icons.bookmark_border, size: 22),
                        ],
                      ),

                      const SizedBox(height: 6),

                      // Rating Row
                      Row(
                        children: [
                          Icon(Icons.star,
                              color: Colors.amber.shade600, size: 18),
                          const SizedBox(width: 4),
                          const Text('5.0/5.0 (255)',
                              style: TextStyle(fontSize: 14)),
                        ],
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        'Salon’s detailed address goes here',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
