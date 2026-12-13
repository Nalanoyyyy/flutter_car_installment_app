import 'package:material_ui/material_ui.dart';

class CarInputUi extends StatefulWidget {
  const CarInputUi({super.key});

  @override
  State<CarInputUi> createState() => _CarInputUiState();
}

class _CarInputUiState extends State<CarInputUi> {
  final TextEditingController _carPriceController = TextEditingController();
  final TextEditingController _downPaymentController = TextEditingController();
  final TextEditingController _interestRateController = TextEditingController();

  final List<int> _monthsList = [24, 36, 48, 60, 72, 84];
  int _selectedMonths = 24;
  double? _monthlyInstallment;

  @override
  void dispose() {
    _carPriceController.dispose();
    _downPaymentController.dispose();
    _interestRateController.dispose();
    super.dispose();
  }

  void _calculateInstallment() {
  final String carPriceText = _carPriceController.text.replaceAll(',', '').trim();
  final String downPercentText = _downPaymentController.text.trim();
  final String interestText = _interestRateController.text.trim();

  // เก็บรายการช่องที่ยังกรอกไม่ครบหรือค่าไม่ถูกต้อง
  final List<String> missingFields = [];

  final double? carPrice = double.tryParse(carPriceText);
  if (carPriceText.isEmpty || carPrice == null || carPrice <= 0) {
    missingFields.add('ราคารถ');
  }

  final double? downPercent = double.tryParse(downPercentText);
  if (downPercentText.isEmpty || downPercent == null || downPercent < 0) {
    missingFields.add('จำนวนเงินดาวน์');
  }

  final double? annualInterest = double.tryParse(interestText);
  if (interestText.isEmpty || annualInterest == null || annualInterest < 0) {
    missingFields.add('ดอกเบี้ย');
  }

  if (missingFields.isNotEmpty) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('กรุณาป้อน${missingFields.join(', ')}'),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
    return;
  }

  // สูตรคำนวณ
  final double downPaymentAmount = carPrice! * downPercent! / 100;
  final double financeAmount = carPrice - downPaymentAmount;
  final double totalInterest =
      financeAmount * (annualInterest! / 100) * (_selectedMonths / 12);
  final double monthly = (financeAmount + totalInterest) / _selectedMonths;

  setState(() {
    _monthlyInstallment = monthly;
  });
}

  void _clearForm() {
    setState(() {
      _carPriceController.clear();
      _downPaymentController.clear();
      _interestRateController.clear();
      _selectedMonths = 24;
      _monthlyInstallment = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FA),
      appBar: AppBar(
        title: const Text(
          'คำนวณงวดรถ',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: const Color(0xFF071626),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'คำนวณงวดรถ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 12),
            Image.asset(
              'assets/images/icons1.png',
            height: 84,
            fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),

            const Text(
              'ราคารถ (บาท)',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _carPriceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 1,299,990.00, 879,000.00',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 14),

            const Text(
              'จำนวนเงินดาวน์ (%)',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _downPaymentController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 15, 20',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 14),

            const Text(
              'ระยะเวลาผ่อน (เดือน)',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _monthsList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.5,
              ),
              itemBuilder: (context, index) {
                final int month = _monthsList[index];
                final bool isSelected = _selectedMonths == month;
                return ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedMonths = month;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isSelected ? const Color(0xFF071626) : Colors.grey.shade300,
                    foregroundColor: isSelected ? Colors.white : Colors.black87,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    '$month',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            const Text(
              'ดอกเบี้ย (ร้อยละต่อปี)',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _interestRateController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'เช่น 1.99, 2.89',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _calculateInstallment,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF071626),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'คำนวณ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _clearForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF5722),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'ยกเลิก',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            if (_monthlyInstallment != null) ...[
              const SizedBox(height: 24),
              const Text(
                'ผลค่างวดรถ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF071626),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Text(
                      'ค่างวดรถ',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _monthlyInstallment!.toStringAsFixed(2),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'บาท/เดือน',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}