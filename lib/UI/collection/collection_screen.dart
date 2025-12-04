import 'package:flutter/material.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({Key? key}) : super(key: key);

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  int currentBanner = 0;

  final List<Map<String, String>> banners = [
    {
      "title": "Daily",
      "subtitle": "Honey Salon",
      "desc":
      "A set of nails with suitable colors will definitely bring you great experiences in the summer.",
      "image": "assets/images/banner1.png"
    },
    {
      "title": "Summer",
      "subtitle": "Honey Salon",
      "desc":
      "A set of nails with suitable colors will definitely bring you great experiences in the summer.",
      "image": "assets/images/banner2.png"
    },
    {
      "title": "Special",
      "subtitle": "Honey Salon",
      "desc": "Unique designs for all seasons.",
      "image": "assets/images/banner3.png"
    },
  ];


  final List<String> categories = [
    "Basic",
    "Nail Arts",
    "Facial",
    "Makeup",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 10),

                  _buildBannerSlider(),
                  const SizedBox(height: 12),

                  _buildSliderIndicator(),
                  const SizedBox(height: 20),

                  _buildSearchBox(),
                  const SizedBox(height: 16),

                  _buildCategories(),
                  const SizedBox(height: 20),

                  _buildNailGrid(),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),

          _buildFloatingButton(),
        ],
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.arrow_back_ios, size: 22),
          const Expanded(
            child: Text(
              "Collection",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF313235),
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Container(width: 24),
        ],
      ),
    );
  }

  // BANNER SLIDER
  Widget _buildBannerSlider() {
    return SizedBox(
      height: 170,
      child: PageView.builder(
        itemCount: banners.length,
        controller: PageController(viewportFraction: 0.84),
        onPageChanged: (index) {
          setState(() => currentBanner = index);
        },
        itemBuilder: (context, index) {
          final item = banners[index];
          return _buildSingleBanner(
            title: item['title']!,
            subtitle: item['subtitle']!,
            desc: item['desc']!,
            img: item['image']!,
          );
        },
      ),
    );
  }

  Widget _buildSingleBanner({
    required String title,
    required String subtitle,
    required String desc,
    required String img,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Container(
            width: 160,
            decoration: const BoxDecoration(
              color: Color(0xFFF25278),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                bottomLeft: Radius.circular(20),
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 28,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 62,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              color: Colors.white,
              child: Text(
                subtitle,
                style: const TextStyle(fontSize: 9, color: Colors.black),
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 90,
            right: 20,
            child: Text(
              desc,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 9,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SLIDER INDICATOR
  Widget _buildSliderIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        banners.length,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentBanner == index ? 28 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: currentBanner == index
                ? const Color(0xFFF25278)
                : const Color(0xFFE0E2E5),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  // SEARCH BOX
  Widget _buildSearchBox() {
    return Container(
      width: 360,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF0F1),
        borderRadius: BorderRadius.circular(10),
      ),
      height: 58,
      child: Row(
        children: const [
          Icon(Icons.search, size: 22, color: Color(0xFFB8BCC1)),
          SizedBox(width: 12),
          Text(
            "Search a nail design",
            style: TextStyle(
              color: Color(0xFFB8BCC1),
              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }

  // CATEGORY FILTER
  Widget _buildCategories() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildFilterButton();
          }
          return _buildCategoryItem(categories[index - 1]);
        },
      ),
    );
  }

  Widget _buildFilterButton() {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(Icons.filter_alt_outlined),
    );
  }

  Widget _buildCategoryItem(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black,
        ),
      ),
    );
  }

  // GRID NAIL ITEMS
  Widget _buildNailGrid() {
    final List<Map<String, String>> items = [
      {
        "title": "Summer",
        "subtitle": "Honey Salon",
        "likes": "1,9k",
        "image": "assets/images/nail1.png"
      },
      {
        "title": "Nail Polish",
        "subtitle": "Honey Salon",
        "likes": "1,9k",
        "image": "assets/images/nail2.png"
      },
      {
        "title": "Healthy Nail",
        "subtitle": "Honey Salon",
        "likes": "1,9k",
        "image": "assets/images/nail3.png"
      },
      {
        "title": "Summer",
        "subtitle": "Honey Salon",
        "likes": "1,9k",
        "image": "assets/images/nail4.png"
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.78,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return _buildNailCard(
            title: item["title"]!,
            subtitle: item["subtitle"]!,
            likes: item["likes"]!,
            img: item["image"]!,
          );
        },
      ),
    );
  }

  Widget _buildNailCard({
    required String title,
    required String subtitle,
    required String likes,
    required String img,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F7),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  img,
                  width: double.infinity,
                  height: 135,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.favorite_border, size: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF313235),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF313235),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.remove_red_eye, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    likes,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF313235),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // FLOATING BUTTON
  Widget _buildFloatingButton() {
    return Positioned(
      right: 16,
      bottom: 30,
      child: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          color: const Color(0xFFF25278),
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 8,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: const Icon(
          Icons.brush,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
