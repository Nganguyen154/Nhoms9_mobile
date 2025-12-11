import 'package:flutter/material.dart';
import 'package:applamdep/services/chatbot_service.dart';

class ChatBotPage extends StatefulWidget {
  const ChatBotPage({super.key});

  @override
  State<ChatBotPage> createState() => _ChatBotPageState();
}

class _ChatBotPageState extends State<ChatBotPage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> messages = [];
  bool _isLoading = false;

  // QUICK REPLY ICON + GRADIENT
  final List<Map<String, dynamic>> quickOptions = [
    {
      "icon": Icons.auto_awesome,
      "text": "Gợi ý mẫu nail đẹp",
      "colors": [Color(0xFFFF9A9E), Color(0xFFFAD0C4)],
    },
    {
      "icon": Icons.palette,
      "text": "Màu nail hợp với da?",
      "colors": [Color(0xFFa18cd1), Color(0xFFfbc2eb)],
    },
    {
      "icon": Icons.trending_up,
      "text": "Trend nail 2025",
      "colors": [Color(0xFF89f7fe), Color(0xFF66a6ff)],
    },
    {
      "icon": Icons.work,
      "text": "Kiểu nail đi làm",
      "colors": [Color(0xFFFFE29F), Color(0xFFFF719A)],
    },
    {
      "icon": Icons.favorite,
      "text": "Phong cách nhẹ nhàng",
      "colors": [Color(0xFFfddb92), Color(0xFFd1fdff)],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chatbot Assistant"),
        backgroundColor: const Color(0xFFF25278),
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                bool isUser = msg["role"] == "user";

                return Align(
                  alignment:
                  isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.pinkAccent : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg["text"]!,
                      style: TextStyle(
                        color: isUser ? Colors.white : Colors.black87,
                        fontSize: 15,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(
            height: 60,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: quickOptions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final item = quickOptions[index];

                return GestureDetector(
                  onTap: () => sendQuickMessage(item["text"]),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: item["colors"].cast<Color>(),
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(item["icon"], color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          item["text"],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          if (_isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Center(child: CircularProgressIndicator()),
            ),

          // ------------------ INPUT FIELD ------------------
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Nhập tin nhắn...",
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _isLoading ? null : sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFFF25278)),
                  onPressed: _isLoading ? null : sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ------------------ SEND NORMAL MESSAGE ------------------
  void sendMessage() async {
    if (_controller.text.trim().isEmpty) return;

    final msg = _controller.text;
    _controller.clear();

    setState(() {
      messages.add({"role": "user", "text": msg});
      _isLoading = true;
    });

    final aiResponse = await ChatbotService.sendMessage(msg);

    setState(() {
      messages.add({"role": "ai", "text": aiResponse});
      _isLoading = false;
    });
  }

  // ------------------ SEND QUICK MESSAGE ------------------
  void sendQuickMessage(String msg) async {
    setState(() {
      messages.add({"role": "user", "text": msg});
      _isLoading = true;
    });

    final aiResponse = await ChatbotService.sendMessage(msg);

    setState(() {
      messages.add({"role": "ai", "text": aiResponse});
      _isLoading = false;
    });
  }
}
