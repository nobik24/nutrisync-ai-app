import 'package:flutter/material.dart';
import '../services/ai_logic.dart';
import '../services/online_ai.dart';
import '../services/memory_service.dart';

class ChatScreen extends StatefulWidget {
  final String initialMessage;
  final String weight;
  final String height;
  final String bodyType;
  final String dietType;
  final String mode;

  ChatScreen({
    this.initialMessage = "",
    required this.weight,
    required this.height,
    required this.bodyType,
    required this.dietType,
    required this.mode,
  });

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  List<Map<String, String>> messages = [];

  bool isTyping = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(vsync: this, duration: Duration(seconds: 1))
          ..repeat();

    messages.add({
      "sender": "bot",
      "text": widget.initialMessage.isNotEmpty
          ? widget.initialMessage
          : "Hey 👋 I’m NutriSync AI"
    });
  }

  void sendMessage() async {
    String userMessage = messageController.text;

    if (userMessage.isEmpty) return;

    // 🧠 Update memory
    MemoryService.updateMemory(userMessage);

    setState(() {
      messages.add({"sender": "user", "text": userMessage});
      isTyping = true;
    });

    messageController.clear();

    String response;

    // 🌐 Online AI first
    response = await OnlineAI.getResponse(
      userMessage,
      widget.weight,
      widget.height,
      widget.bodyType,
      widget.dietType,
    );

    // 🔁 fallback
    if (response.contains("⚠️") || response.isEmpty) {
      response = AiLogic.getResponse(
        userMessage,
        widget.weight,
        widget.height,
        widget.bodyType,
        widget.dietType,
        widget.mode,
      );
    }

    await Future.delayed(Duration(milliseconds: 800));

    setState(() {
      isTyping = false;
      messages.add({"sender": "bot", "text": response});
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Widget buildMessage(Map<String, String> msg) {
    bool isUser = msg["sender"] == "user";

    return AnimatedOpacity(
      duration: Duration(milliseconds: 400),
      opacity: 1,
      child: Align(
        alignment:
            isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 6),
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.85),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color:
                  isUser ? Colors.cyanAccent : Colors.purpleAccent,
            ),
            boxShadow: [
              BoxShadow(
                color: (isUser
                        ? Colors.cyanAccent
                        : Colors.purpleAccent)
                    .withOpacity(0.5),
                blurRadius: 15,
              )
            ],
          ),
          child: SelectableText(
            msg["text"]!,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget typingIndicator() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Text(
            "AI is typing",
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(width: 6),
          AnimatedBuilder(
            animation: _animationController,
            builder: (_, __) {
              int dots = (_animationController.value * 3).floor();
              return Text(
                "." * dots,
                style: TextStyle(color: Colors.cyanAccent),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0F1C),
      appBar: AppBar(
        title: Text("NutriSync AI ⚡"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: EdgeInsets.all(12),
              children: [
                ...messages.map(buildMessage).toList(),
                if (isTyping) typingIndicator(),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Ask anything...",
                      hintStyle: TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Colors.black,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.cyanAccent),
                  onPressed: sendMessage,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}