import 'package:flutter/material.dart';
import 'homepage.dart';
import 'usersession.dart';
import 'package:confetti/confetti.dart';

class DetailPage extends StatefulWidget {
  final Restaurant restaurant;

  const DetailPage({
    super.key,
    required this.restaurant,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {



  
  static const Color bgColor = Color(0xFF2B2B2B);
  static const Color cardColor = Color(0xFF3A3A3A);
  static const Color accentColor = Color(0xFFF9A23B);

  String selectedDate = 'Date';
  String selectedTime = 'Time';
  TimeOfDay? selectedTimeOfDay;
  int selectedPeople = 2;

  bool showSlots = false;
  bool showReservationForm = false;


  String? selectedSlot;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  bool useSavedPoints = false;
    ConfettiController? _confettiController;
   


            @override
  void initState() {
    super.initState();

    
    if (UserSession.isLoggedIn) {
      fullNameController.text = UserSession.fullName;
      phoneController.text = UserSession.phone;
      emailController.text = UserSession.email;
    }

    _confettiController = ConfettiController(duration: const Duration(seconds: 2)); 

  }

  bool get _isFormComplete {
    return selectedDate != 'Date' &&
        selectedTime != 'Time' &&
        selectedPeople > 0;
  }

  bool get _isSlotSelected => selectedSlot != null;

 
  List<String> get timeRanges {
    List<String> ranges = [];
    for (int hour = 8; hour < 20; hour++) {
      final startHour = hour.toString().padLeft(2, '0');
      final endHour = (hour + 1).toString().padLeft(2, '0');
      ranges.add('$startHour:00 - $endHour:00');
    }
    return ranges;
  }

  
  List<String> generateSlots() {
    if (selectedTime == 'Time') return [];
    final startTimeStr = selectedTime.split(' - ')[0]; 
    final parts = startTimeStr.split(':');
    int startHour = int.parse(parts[0]);

    List<String> slots = [];
    for (int i = 0; i < 4; i++) {
      int slotStartHour = startHour + i;
      int slotEndHour = slotStartHour + 1;
      if (slotEndHour > 20) break; 
      String slot = '${slotStartHour.toString().padLeft(2, '0')}:00 - ${slotEndHour.toString().padLeft(2, '0')}:00';
      slots.add(slot);
    }
    return slots;
  }

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
     _confettiController?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 63, 60, 60),
        ),
        title: const SizedBox.shrink(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              widget.restaurant.image,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            _content(),
            if (showSlots) _slotsSection(),
            if (showReservationForm) _reservationForm(),
            if (showReservationForm) _finalInfoTextSection(),
            if (showReservationForm) _reserveNowButton(),
          ],
        ),
      ),
    );
  }

  Widget _content() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
_infoRow(
  Icons.location_on,
  widget.restaurant.address,
  '',
),
const SizedBox(height: 6),

_infoRow(
  Icons.access_time,
  widget.restaurant.timing,
  '',
),
const SizedBox(height: 6),

_infoRow(
  Icons.restaurant_menu,
  'Breakfast | Lunch | Dinner',
  '',
),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Description',
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.restaurant.description,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _chip(
                icon: Icons.calendar_today,
                text: selectedDate,
                onTap: _pickDate,
              ),
              const SizedBox(width: 10),
              _chip(
                icon: Icons.access_time,
                text: selectedTime,
                onTap: _pickTime,
              ),
              const SizedBox(width: 10),
              _chip(
                icon: Icons.people,
                text: '$selectedPeople People',
                onTap: _pickPeople,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    _isFormComplete ? accentColor : Colors.grey.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: _isFormComplete
                  ? () {
                      setState(() {
                        showSlots = true;
                        showReservationForm = false;
                        selectedSlot = null;
                      });
                    }
                  : null,
              child: Text(
                'Find Slots',
                style: TextStyle(
                  color: _isFormComplete ? Colors.black : Colors.grey.shade400,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

 Widget _slotsSection() {
    final slots = generateSlots();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Available Time Slots',
            style: TextStyle(
              color: accentColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: slots.map((slot) {
              final bool isSelected = slot == selectedSlot;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedSlot = slot;
                  });
                },
                child: Container(
                  width: 100,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color:
                        isSelected ? accentColor : const Color(0xFF5A5A5A),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    slot,
                    style: TextStyle(
                      color:
                          isSelected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _isSlotSelected
                  ? () {
                      setState(() {
                        showReservationForm = true;
                      });
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    _isSlotSelected ? accentColor : Colors.grey.shade700,
              ),
              child: Text(
                'Make Reservation',
                style: TextStyle(
                  color:
                      _isSlotSelected ? Colors.black : Colors.grey.shade400,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _reservationForm() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
_infoRow(
  Icons.calendar_today,
  '$selectedDate | ${selectedSlot ?? ''}',
  '',
),
const SizedBox(height: 6),
_infoRow(
  Icons.people,
  '$selectedPeople Guests',
  '',
),

          const SizedBox(height: 20),
          const Text(
            'Full name',
            style: TextStyle(
              color: accentColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: fullNameController,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: cardColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              hintText: 'Enter your full name',
              hintStyle: TextStyle(color: Colors.grey.shade400),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Phone number',
            style: TextStyle(
              color: accentColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: cardColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              hintText: 'Enter your phone number',
              hintStyle: TextStyle(color: Colors.grey.shade400),
              prefixIcon: const Icon(Icons.phone, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Email Address (Optional)',
            style: TextStyle(
              color: accentColor,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: cardColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              hintText: 'Enter your email',
              hintStyle: TextStyle(color: Colors.grey.shade400),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
          Checkbox(
                 value: useSavedPoints,
                       onChanged: (value) {
                          setState(() {
                        useSavedPoints = value ?? false;
                   });
                       },
                         checkColor: Colors.white,
                      fillColor: MaterialStateProperty.resolveWith(
                            (states) => accentColor,
                                      ),
                             ),

              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Use Your Saved Points',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
             Tooltip(
          message: useSavedPoints
                   ? 'Saved points will be applied at checkout'
                        : 'You don\'t have any saved points',
                             child: const Icon(Icons.info_outline, color: Colors.grey),
                            ),
            ],
          ),
        ],
      ),
    );
  }
  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: accentColor,
              surface: cardColor,
            ),
          ),
          child: child!,
        );
      },
    );
    if (date != null) {
      setState(() {
        selectedDate = '${date.day}/${date.month}/${date.year}';
      });
    }
  }
  void _pickTime() {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: const Text(
            'Select Time',
            style: TextStyle(color: Colors.white),
          ),
          content: SizedBox(
            width: double.maxFinite,
            height: 300,
            child: ListView.builder(
              itemCount: timeRanges.length,
              itemBuilder: (context, index) {
                final timeRange = timeRanges[index];
                return GestureDetector(
                  onTap: () {
                    final startTime = timeRange.split(' - ')[0];
                    final parts = startTime.split(':');
                    setState(() {
                      selectedTime = timeRange;
                      selectedTimeOfDay = TimeOfDay(
                        hour: int.parse(parts[0]),
                        minute: int.parse(parts[1]),
                      );
                      showSlots = false;
                      showReservationForm = false;
                      selectedSlot = null;
                    });
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: accentColor),
                    ),
                    child: Text(
                      timeRange,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
          ],
        );
      },
    );
  }
  void _pickPeople() {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) {
        int tempPeople = selectedPeople;

        return AlertDialog(
          backgroundColor: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          title: const Text(
            'Select People',
            style: TextStyle(color: Colors.white),
          ),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove, color: Colors.white),
                    onPressed: tempPeople > 1
                        ? () {
                            setStateDialog(() => tempPeople--);
                          }
                        : null,
                  ),
                  Text(
                    '$tempPeople',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: tempPeople < 12
                        ? () {
                            setStateDialog(() => tempPeople++);
                          }
                        : null,
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
              ),
              onPressed: () {
                setState(() {
                  selectedPeople = tempPeople;
                });
                Navigator.pop(context);
              },
              child: const Text(
                'Done',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        );
      },
    );
  }

Widget _infoRow(IconData icon, String left, String right) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: accentColor, size: 18),
        const SizedBox(width: 10),

        Text(
          left,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),

        if (right.isNotEmpty) ...[
          const SizedBox(width: 10),
          const Text(
            '|',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(width: 10),
          Text(
            right,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ],
      ],
    ),
  );
}
  Widget _chip({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: accentColor, size: 18),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  text,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _finalInfoTextSection() {
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Divider(color: accentColor),

        SizedBox(height: 12),

        Text(
          'Receive offers and other emails from this restaurant',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),

        SizedBox(height: 14),

        Text(
          'Cancellation Policy: While you won\'t be charged if you need to cancel, '
          'we ask that you do so at least 24 hours in advance.',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 13,
            fontStyle: FontStyle.italic,
            height: 1.5,
          ),
        ),

        SizedBox(height: 14),

        Text(
          'All transmission of personally identifiable information is via secure channels. '
          'By clicking "Reserve Now" you agree to TableBooky\'s Terms of Use and Privacy Policy.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 13,
            fontStyle: FontStyle.italic,
            height: 1.5,
          ),
        ),

                SizedBox(height: 14),
                Divider(color: accentColor),
              ],
            ),
          );
        }
Widget _reserveNowButton() {
  // Button enabled only if required fields are filled
  final isFormComplete = fullNameController.text.isNotEmpty &&
      phoneController.text.isNotEmpty &&
      emailController.text.isNotEmpty; // remove this if email optional

  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
    child: SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isFormComplete ? accentColor : Colors.grey.shade700,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: isFormComplete
            ? () {
                // Play confetti
                _confettiController?.play();

                // Show popup
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    return Dialog(
                      backgroundColor: Colors.transparent,
                      insetPadding: const EdgeInsets.all(24),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF3A3A3A),
                                  Color(0xFF1E1E1E),
                                ],
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black54,
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF2C2C2C),
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    color: Color(0xFFFFA726),
                                    size: 32,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Table Booked Successfully',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                _infoRow(Icons.person, fullNameController.text, phoneController.text),
                                _infoRow(Icons.calendar_today, selectedDate, selectedSlot ?? ''),
                                _infoRow(Icons.people, '$selectedPeople Guests', ''),
                                if (emailController.text.isNotEmpty)
                                  _infoRow(Icons.email, emailController.text, ''),
                                const SizedBox(height: 20),
                                // You saved info
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2C2C2C),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(Icons.savings, color: Color(0xFFFFA726)),
                                      SizedBox(width: 10),
                                      Text(
                                        'You saved ₹5 on this booking',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                                // Back / Done button
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: accentColor,
                                    ),
                                    onPressed: () {
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(builder: (_) => const HomePage()),
                                        (route) => false,
                                      );
                                    },
                                    child: const Text(
                                      'Done',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Confetti on top
                          ConfettiWidget(
                            confettiController: _confettiController!,
                            blastDirectionality: BlastDirectionality.explosive,
                            shouldLoop: false,
                            colors: const [
                              Colors.red,
                              Colors.blue,
                              Colors.green,
                              Colors.yellow,
                              Colors.orange,
                              Colors.purple,
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
            : null, 
        child: const Text(
          'Reserve Now',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}

}
