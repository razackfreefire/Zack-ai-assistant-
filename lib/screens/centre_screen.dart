import 'package:flutter/material.dart';

import '../centres.dart';
import '../theme.dart';
import '../widgets/pearl_orb.dart';

/// Shows the correct screen for each centre.
class CentreScreen extends StatelessWidget {
  final CentreInfo info;
  final bool showPearl;

  const CentreScreen({
    super.key,
    required this.info,
    this.showPearl = false,
  });

  @override
  Widget build(BuildContext context) {
    if (showPearl) {
      return const AssistantChatScreen();
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: alpha(info.color, 0.2),
              ),
              child: Icon(
                info.icon,
                color: info.color,
                size: 32,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            info.title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: ZColors.softWhite,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            info.subtitle,
            style: const TextStyle(
              fontSize: 14,
              color: ZColors.muted,
            ),
          ),
          const SizedBox(height: 18),
          const _StatusNote(),
          const SizedBox(height: 18),
          const Text(
            'Planned features',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: ZColors.softWhite,
            ),
          ),
          const SizedBox(height: 8),
          for (final feature in info.features)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.radio_button_unchecked,
                    size: 18,
                    color: info.color,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      feature,
                      style: const TextStyle(
                        fontSize: 14,
                        color: ZColors.softWhite,
                      ),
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

class _StatusNote extends StatelessWidget {
  const _StatusNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: alpha(ZColors.gold, 0.12),
        border: Border.all(
          color: alpha(ZColors.gold, 0.4),
        ),
      ),
      child: const Text(
        'Not built yet. This screen is only the layout. '
        'The features below are planned.',
        style: TextStyle(
          fontSize: 13,
          height: 1.35,
          color: ZColors.softWhite,
        ),
      ),
    );
  }
}

/// Assistant chat screen.
/// Messages and placeholder replies stay on this device.
class AssistantChatScreen extends StatefulWidget {
  const AssistantChatScreen({super.key});

  @override
  State<AssistantChatScreen> createState() =>
      _AssistantChatScreenState();
}

class _AssistantChatScreenState extends State<AssistantChatScreen> {
  final TextEditingController _messageController =
      TextEditingController();

  final ScrollController _scrollController =
      ScrollController();

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text: 'Hello! I am ZACK AI Assistant. '
          'You can type a message here. '
          'My real AI service still needs to be connected.',
      isUser: false,
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        _ChatMessage(
          text: text,
          isUser: true,
        ),
      );

      _messages.add(
        const _ChatMessage(
          text: 'Your message has been received. '
              'The real AI service has not been connected yet.',
          isUser: false,
        ),
      );
    });

    _messageController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 12),
          const PearlOrb(size: 130),
          const SizedBox(height: 8),
          const Text(
            'ZACK AI Assistant',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: ZColors.softWhite,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Your personal assistant',
            style: TextStyle(
              fontSize: 13,
              color: ZColors.muted,
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];

                return Align(
                  alignment: message.isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: const BoxConstraints(
                      maxWidth: 290,
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: message.isUser
                          ? alpha(ZColors.gold, 0.22)
                          : alpha(ZColors.softWhite, 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: message.isUser
                            ? alpha(ZColors.gold, 0.5)
                            : alpha(ZColors.softWhite, 0.12),
                      ),
                    ),
                    child: Text(
                      message.text,
                      style: const TextStyle(
                        color: ZColors.softWhite,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            decoration: BoxDecoration(
              color: alpha(ZColors.midnight, 0.95),
              border: Border(
                top: BorderSide(
                  color: alpha(ZColors.softWhite, 0.12),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    minLines: 1,
                    maxLines: 4,
                    style: const TextStyle(
                      color: ZColors.softWhite,
                    ),
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      hintStyle: const TextStyle(
                        color: ZColors.muted,
                      ),
                      filled: true,
                      fillColor: alpha(ZColors.softWhite, 0.08),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _sendMessage,
                  style: IconButton.styleFrom(
                    backgroundColor: ZColors.gold,
                    foregroundColor: ZColors.midnight,
                  ),
                  icon: const Icon(Icons.send_rounded),
                  tooltip: 'Send message',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;

  const _ChatMessage({
    required this.text,
    required this.isUser,
  });
}
