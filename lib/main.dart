import 'package:flutter/material.dart';

void main() {
  runApp(const NabhaTelemedicineApp());
}

// Data models for the app
class ChatMessage {
  final String text;
  final bool isUser;
  ChatMessage({required this.text, required this.isUser});
}

class MedicalRecord {
  final String title;
  final String date;
  final String details;
  MedicalRecord({required this.title, required this.date, required this.details});
}

// Main App Widget
class NabhaTelemedicineApp extends StatelessWidget {
  const NabhaTelemedicineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SwasthyaSaathi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade600),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // State variables for navigation and data
  int _currentViewIndex = 0; // 0: Home, 1: AI Chat, 2: Records
  List<ChatMessage> _chatMessages = [];
  final TextEditingController _chatController = TextEditingController();
  final List<MedicalRecord> _medicalHistory = [
    MedicalRecord(
      title: 'Prescription for Fever',
      date: '2024-09-01',
      details: 'Medication: Paracetamol, 500mg. Take 1 tablet twice a day for 3 days after meals.',
    ),
    MedicalRecord(
      title: 'Lab Report: Blood Test',
      date: '2024-08-25',
      details: 'Hemoglobin: 13.5 g/dL (Normal). White Blood Cell Count: 7,200/μL (Normal).',
    ),
    MedicalRecord(
      title: 'Consultation: General Check-up',
      date: '2024-07-10',
      details: 'Notes: Patient presented with general fatigue. Advised to improve diet and hydration. No significant issues found.',
    ),
  ];
  String _currentLanguage = 'en';

  @override
  void initState() {
    super.initState();
    // Add initial welcome message from the AI doctor
    _addAiMessage('Hello! I am your AI Doctor. How can I help you today?');
  }

  void _addAiMessage(String message) {
    setState(() {
      _chatMessages.add(ChatMessage(text: message, isUser: false));
    });
  }

  void _sendUserMessage(String message) {
    if (message.isNotEmpty) {
      setState(() {
        _chatMessages.add(ChatMessage(text: message, isUser: true));
        _chatController.clear();
      });
      // Simulate an AI response after a short delay
      _simulateAiResponse(message);
    }
  }

  void _simulateAiResponse(String userMessage) {
    Future.delayed(const Duration(seconds: 2), () {
      String response = "I'm processing your request. Please provide more details about your symptoms.";
      if (userMessage.toLowerCase().contains('fever')) {
        response = "I see you have a fever. What is your body temperature, and do you have any other symptoms like a cough or body ache?";
      } else if (userMessage.toLowerCase().contains('headache')) {
        response = "A headache can have many causes. Can you describe the type of pain and how long you've had it?";
      } else if (userMessage.toLowerCase().contains('thank you')) {
        response = "You're welcome! I'm here to assist you anytime.";
      }
      _addAiMessage(response);
    });
  }

  // Get localized text
  String _getTranslatedText(String key) {
    final Map<String, Map<String, String>> translations = {
      'en': {
        'app_name': 'Telemed',
        'welcome_title': 'Welcome to Telemed',
        'welcome_subtitle': 'Your digital partner for easy and accessible healthcare.',
        'ai_chat_card_title': 'Consult Our AI Doctor',
        'ai_chat_card_subtitle': 'Chat about your symptoms and get a quick assessment.',
        'records_card_title': 'View My Health Records',
        'records_card_subtitle': 'Access your medical history, reports, and prescriptions.',
        'ai_doctor_header': 'AI Doctor',
        'online_status': 'Online',
        'chat_input_placeholder': 'Type your symptoms here...',
        'my_records_header': 'My Health Records',
        'patient_profile_title': 'Patient Profile',
        'name_label': 'Name: Ram Singh',
        'age_label': 'Age: 45',
        'village_label': 'Village: Nabha Rural',
        'history_title': 'Medical History',
        'history_label': 'Consultation on',
        'details_label': 'Details: ',
      },
      'hi': {
        'app_name': 'स्वास्थ्य साथी',
        'welcome_title': 'स्वास्थ्य साथी में आपका स्वागत है',
        'welcome_subtitle': 'आसान और सुलभ स्वास्थ्य सेवा के लिए आपका डिजिटल साथी।',
        'ai_chat_card_title': 'हमारे एआई डॉक्टर से सलाह लें',
        'ai_chat_card_subtitle': 'अपने लक्षणों के बारे में चैट करें और त्वरित आकलन प्राप्त करें।',
        'records_card_title': 'मेरे स्वास्थ्य रिकॉर्ड देखें',
        'records_card_subtitle': 'अपना मेडिकल इतिहास, रिपोर्ट और नुस्खे देखें।',
        'ai_doctor_header': 'एआई डॉक्टर',
        'online_status': 'ऑनलाइन',
        'chat_input_placeholder': 'अपने लक्षण यहां टाइप करें...',
        'my_records_header': 'मेरे स्वास्थ्य रिकॉर्ड',
        'patient_profile_title': 'रोगी प्रोफ़ाइल',
        'name_label': 'नाम: राम सिंह',
        'age_label': 'आयु: 45',
        'village_label': 'गाँव: नाभा ग्रामीण',
        'history_title': 'चिकित्सा इतिहास',
        'history_label': 'परामर्श की तिथि:',
        'details_label': 'विवरण: ',
      },
    };
    return translations[_currentLanguage]![key] ?? key;
  }

  @override
  Widget build(BuildContext context) {
    Widget currentView;
    switch (_currentViewIndex) {
      case 1:
        currentView = _buildChatView();
        break;
      case 2:
        currentView = _buildRecordsView();
        break;
      default:
        currentView = _buildHomeView();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _currentViewIndex == 0 ? AppBar(
        title: Text(
          _getTranslatedText('app_name'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: DropdownButton<String>(
              value: _currentLanguage,
              icon: const Icon(Icons.language),
              underline: const SizedBox(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _currentLanguage = newValue;
                  });
                }
              },
              items: <String>['en', 'hi'].map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value == 'en' ? 'English' : 'हिन्दी'),
                );
              }).toList(),
            ),
          ),
        ],
      ) : null,
      body: currentView,
    );
  }

  Widget _buildHomeView() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade500, Colors.indigo.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  _getTranslatedText('welcome_title'),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8.0),
                Text(
                  _getTranslatedText('welcome_subtitle'),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24.0),
          Expanded(
            child: GridView.count(
              crossAxisCount: 1, // Single column for mobile
              childAspectRatio: 2.5,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                _buildHomeCard(
                  title: _getTranslatedText('ai_chat_card_title'),
                  subtitle: _getTranslatedText('ai_chat_card_subtitle'),
                  icon: Icons.chat_bubble_outline,
                  onTap: () {
                    setState(() {
                      _currentViewIndex = 1;
                    });
                  },
                ),
                _buildHomeCard(
                  title: _getTranslatedText('records_card_title'),
                  subtitle: _getTranslatedText('records_card_subtitle'),
                  icon: Icons.folder_open_outlined,
                  onTap: () {
                    setState(() {
                      _currentViewIndex = 2;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.0),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Icon(icon, color: Colors.blue.shade600),
              ),
              const SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatView() {
    return Column(
      children: [
        // Chat Header
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.grey),
                onPressed: () {
                  setState(() {
                    _currentViewIndex = 0;
                  });
                },
              ),
              const CircleAvatar(
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 12.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getTranslatedText('ai_doctor_header'),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    _getTranslatedText('online_status'),
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Chat Messages
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: _chatMessages.length,
            itemBuilder: (context, index) {
              final message = _chatMessages[index];
              return _buildMessageBubble(message.text, message.isUser);
            },
          ),
        ),
        // Chat Input
        Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _chatController,
                  decoration: InputDecoration(
                    hintText: _getTranslatedText('chat_input_placeholder'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24.0),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
                  ),
                  onSubmitted: _sendUserMessage,
                ),
              ),
              const SizedBox(width: 8.0),
              FloatingActionButton(
                onPressed: () => _sendUserMessage(_chatController.text),
                mini: true,
                backgroundColor: Colors.blue.shade600,
                child: const Icon(Icons.send, color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMessageBubble(String text, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        margin: const EdgeInsets.symmetric(vertical: 4.0),
        decoration: BoxDecoration(
          color: isUser ? Colors.blue.shade600 : Colors.grey.shade200,
          borderRadius: isUser
              ? const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
          )
              : const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isUser ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildRecordsView() {
    return Column(
      children: [
        // Records Header
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.grey),
                onPressed: () {
                  setState(() {
                    _currentViewIndex = 0;
                  });
                },
              ),
              const SizedBox(width: 12.0),
              Text(
                _getTranslatedText('my_records_header'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileCard(),
                const SizedBox(height: 24.0),
                Text(
                  _getTranslatedText('history_title'),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12.0),
                ..._medicalHistory.map((record) => _buildHistoryCard(record)).toList(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _getTranslatedText('patient_profile_title'),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const Divider(height: 20, thickness: 1),
            Text(
              _getTranslatedText('name_label'),
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 4.0),
            Text(
              _getTranslatedText('age_label'),
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 4.0),
            Text(
              _getTranslatedText('village_label'),
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryCard(MedicalRecord record) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_getTranslatedText('history_label')} ${record.date}',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              record.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              '${_getTranslatedText('details_label')}${record.details}',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
