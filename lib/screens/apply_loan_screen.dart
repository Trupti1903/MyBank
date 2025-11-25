import 'package:flutter/material.dart';
import 'dart:math';
import '../services/storage_service.dart';

class ApplyLoanScreen extends StatefulWidget {
  const ApplyLoanScreen({super.key});

  @override
  State<ApplyLoanScreen> createState() => _ApplyLoanScreenState();
}

class _ApplyLoanScreenState extends State<ApplyLoanScreen> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;

  // Step 1 - Loan Details
  String _selectedLoanType = 'Personal Loan';
  final _loanAmountController = TextEditingController();
  String _selectedTenure = '12 months';
  final _purposeController = TextEditingController();

  // Step 2 - Personal Information
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _dobController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();

  // Step 3 - Employment Details
  String _employmentStatus = 'Employed';
  final _employerNameController = TextEditingController();
  final _jobTitleController = TextEditingController();
  final _monthlyIncomeController = TextEditingController();
  final _workExperienceController = TextEditingController();

  // Step 4 - Financial Information
  final _existingLoansController = TextEditingController();
  final _creditScoreController = TextEditingController();
  String _hasCollateral = 'No';

  // Step 5 - Bank Details
  final _bankNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _ifscCodeController = TextEditingController();

  // Loan calculation variables
  double _monthlyEMI = 0;
  double _totalInterest = 0;
  double _totalPayable = 0;
  bool _isEligible = false;

  final Map<String, double> _loanInterestRates = {
    'Personal Loan': 10.5,
    'Home Loan': 8.5,
    'Education Loan': 9.0,
    'Business Loan': 11.0,
    'Auto Loan': 9.5,
  };

  final List<String> _loanTypes = [
    'Personal Loan',
    'Home Loan',
    'Education Loan',
    'Business Loan',
    'Auto Loan',
  ];

  final List<String> _tenureOptions = [
    '6 months',
    '12 months',
    '24 months',
    '36 months',
    '48 months',
    '60 months',
    '120 months',
    '180 months',
    '240 months',
  ];

  @override
  void dispose() {
    _loanAmountController.dispose();
    _purposeController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _employerNameController.dispose();
    _jobTitleController.dispose();
    _monthlyIncomeController.dispose();
    _workExperienceController.dispose();
    _existingLoansController.dispose();
    _creditScoreController.dispose();
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _ifscCodeController.dispose();
    super.dispose();
  }

  void _calculateEMI() {
    if (_loanAmountController.text.isEmpty) return;

    double principal = double.tryParse(_loanAmountController.text) ?? 0;
    double annualRate = _loanInterestRates[_selectedLoanType] ?? 10.0;
    int tenureMonths = int.tryParse(_selectedTenure.split(' ')[0]) ?? 12;

    double monthlyRate = annualRate / (12 * 100);
    double emi = (principal * monthlyRate * pow(1 + monthlyRate, tenureMonths)) /
        (pow(1 + monthlyRate, tenureMonths) - 1);

    setState(() {
      _monthlyEMI = emi;
      _totalPayable = emi * tenureMonths;
      _totalInterest = _totalPayable - principal;
    });
  }

  void _checkEligibility() {
    double monthlyIncome = double.tryParse(_monthlyIncomeController.text) ?? 0;
    double loanAmount = double.tryParse(_loanAmountController.text) ?? 0;
    int creditScore = int.tryParse(_creditScoreController.text) ?? 0;
    double existingLoans = double.tryParse(_existingLoansController.text) ?? 0;

    // Simple eligibility logic
    double debtToIncome = (existingLoans + _monthlyEMI) / monthlyIncome;
    
    setState(() {
      _isEligible = creditScore >= 650 && 
                    debtToIncome <= 0.5 && 
                    monthlyIncome >= _monthlyEMI * 3;
    });
  }

  void _nextStep() {
    if (_currentStep == 0) {
      if (_loanAmountController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter loan amount')),
        );
        return;
      }
      _calculateEMI();
    }

    if (_currentStep == 2) {
      _checkEligibility();
    }

    if (_formKey.currentState!.validate()) {
      if (_currentStep < 5) {
        setState(() {
          _currentStep++;
        });
      }
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _submitApplication() async {
    if (!_isEligible) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 30),
              SizedBox(width: 10),
              Text('Eligibility Check'),
            ],
          ),
          content: const Text(
            'Based on the information provided, you may not be eligible for this loan amount. Our team will review your application and contact you shortly.',
            style: TextStyle(fontSize: 15, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _saveAndShowSuccess();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9C27B0),
              ),
              child: const Text('Submit Anyway'),
            ),
          ],
        ),
      );
    } else {
      _saveAndShowSuccess();
    }
  }

  void _saveAndShowSuccess() async {
    // Create loan object
    final loan = {
      'type': _selectedLoanType,
      'amount': _loanAmountController.text,
      'tenure': _selectedTenure,
      'purpose': _purposeController.text,
      'emi': _monthlyEMI.toStringAsFixed(2),
      'bankName': _bankNameController.text,
      'accountNumber': _accountNumberController.text,
      'ifsc': _ifscCodeController.text,
      'status': _isEligible ? 'Approved' : 'Pending', // Simple logic for demo
      'date': DateTime.now().toIso8601String(),
    };

    // Save to local storage
    await StorageService.saveLoan(loan);

    if (mounted) {
      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Color(0xFF4CAF50),
                size: 60,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Application Submitted!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Your loan application has been submitted successfully!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Application ID',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'LN${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF9C27B0),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'We will review your application and contact you within 2-3 business days.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9C27B0),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Back to Dashboard',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF9C27B0),
              Colors.white,
            ],
            stops: const [0.0, 0.3],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const Text(
                      'Apply for Loan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Progress Indicator
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 25),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Step ${_currentStep + 1} of 6',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF9C27B0),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: (_currentStep + 1) / 6,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF9C27B0),
                        ),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Step Content
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Form(
                    key: _formKey,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(25),
                      child: _buildStepContent(),
                    ),
                  ),
                ),
              ),

              // Navigation Buttons
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    if (_currentStep > 0) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _previousStep,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: const BorderSide(color: Color(0xFF9C27B0), width: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Previous',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF9C27B0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                    ],
                    Expanded(
                      flex: _currentStep == 0 ? 1 : 1,
                      child: ElevatedButton(
                        onPressed: _currentStep == 5 ? _submitApplication : _nextStep,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9C27B0),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                        ),
                        child: Text(
                          _currentStep == 5 ? 'Submit Application' : 'Next',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildStep1LoanDetails();
      case 1:
        return _buildStep2PersonalInfo();
      case 2:
        return _buildStep3EmploymentDetails();
      case 3:
        return _buildStep4FinancialInfo();
      case 4:
        return _buildStep5BankDetails();
      case 5:
        return _buildStep6Review();
      default:
        return Container();
    }
  }

  // Step 1 - Loan Details with EMI Calculator
  Widget _buildStep1LoanDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Loan Details',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 25),
        
        const Text('Loan Type', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _selectedLoanType,
          decoration: _inputDecoration('Select loan type', Icons.category),
          items: _loanTypes.map((type) {
            return DropdownMenuItem(value: type, child: Text(type));
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedLoanType = value!;
            });
            _calculateEMI();
          },
        ),
        const SizedBox(height: 20),
        
        const Text('Loan Amount (₹)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _loanAmountController,
          keyboardType: TextInputType.number,
          decoration: _inputDecoration('Enter loan amount', Icons.currency_rupee),
          onChanged: (_) => _calculateEMI(),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Required';
            if (double.tryParse(value) == null) return 'Invalid amount';
            if (double.parse(value) < 10000) return 'Minimum ₹10,000';
            return null;
          },
        ),
        const SizedBox(height: 20),
        
        const Text('Loan Tenure', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _selectedTenure,
          decoration: _inputDecoration('Select tenure', Icons.calendar_today),
          items: _tenureOptions.map((tenure) {
            return DropdownMenuItem(value: tenure, child: Text(tenure));
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedTenure = value!;
            });
            _calculateEMI();
          },
        ),
        const SizedBox(height: 20),
        
        const Text('Purpose of Loan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _purposeController,
          maxLines: 3,
          decoration: _inputDecoration('Describe the purpose', Icons.description),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
        
        if (_monthlyEMI > 0) ...[
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9C27B0), Color(0xFFBA68C8)],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                const Text(
                  'EMI Calculator',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 15),
                _emiRow('Monthly EMI', '₹${_monthlyEMI.toStringAsFixed(2)}'),
                const Divider(color: Colors.white30, height: 20),
                _emiRow('Interest Rate', '${_loanInterestRates[_selectedLoanType]}% p.a.'),
                const Divider(color: Colors.white30, height: 20),
                _emiRow('Total Interest', '₹${_totalInterest.toStringAsFixed(2)}'),
                const Divider(color: Colors.white30, height: 20),
                _emiRow('Total Payable', '₹${_totalPayable.toStringAsFixed(2)}'),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _emiRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // Step 2 - Personal Information
  Widget _buildStep2PersonalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Personal Information',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 25),
        
        const Text('First Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _firstNameController,
          decoration: _inputDecoration('Enter first name', Icons.person),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 20),
        
        const Text('Last Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _lastNameController,
          decoration: _inputDecoration('Enter last name', Icons.person_outline),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 20),
        
        const Text('Date of Birth', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _dobController,
          decoration: _inputDecoration('DD/MM/YYYY', Icons.cake),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 20),
        
        const Text('Phone Number', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: _inputDecoration('Enter phone number', Icons.phone),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Required';
            if (value.length < 10) return 'Invalid phone number';
            return null;
          },
        ),
        const SizedBox(height: 20),
        
        const Text('Email Address', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: _inputDecoration('Enter email', Icons.email),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Required';
            if (!value.contains('@')) return 'Invalid email';
            return null;
          },
        ),
      ],
    );
  }

  // Step 3 - Employment Details
  Widget _buildStep3EmploymentDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Employment Details',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 25),
        
        const Text('Employment Status', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        ...['Employed', 'Self-employed', 'Business Owner'].map((status) {
          return RadioListTile<String>(
            title: Text(status),
            value: status,
            groupValue: _employmentStatus,
            onChanged: (value) => setState(() => _employmentStatus = value!),
            activeColor: const Color(0xFF9C27B0),
          );
        }),
        const SizedBox(height: 20),
        
        const Text('Employer/Business Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _employerNameController,
          decoration: _inputDecoration('Enter employer name', Icons.business),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 20),
        
        const Text('Job Title/Designation', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _jobTitleController,
          decoration: _inputDecoration('Enter job title', Icons.work),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 20),
        
        const Text('Monthly Income (₹)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _monthlyIncomeController,
          keyboardType: TextInputType.number,
          decoration: _inputDecoration('Enter monthly income', Icons.account_balance_wallet),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Required';
            if (double.tryParse(value) == null) return 'Invalid amount';
            return null;
          },
        ),
        const SizedBox(height: 20),
        
        const Text('Work Experience (Years)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _workExperienceController,
          keyboardType: TextInputType.number,
          decoration: _inputDecoration('Enter years of experience', Icons.history),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
      ],
    );
  }

  // Step 4 - Financial Information
  Widget _buildStep4FinancialInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Financial Information',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 25),
        
        const Text('Existing Monthly Loan EMIs (₹)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _existingLoansController,
          keyboardType: TextInputType.number,
          decoration: _inputDecoration('Enter total EMIs (0 if none)', Icons.account_balance),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 20),
        
        const Text('Credit Score', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _creditScoreController,
          keyboardType: TextInputType.number,
          decoration: _inputDecoration('Enter credit score (300-900)', Icons.stars),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Required';
            int? score = int.tryParse(value);
            if (score == null || score < 300 || score > 900) {
              return 'Score must be between 300-900';
            }
            return null;
          },
        ),
        const SizedBox(height: 20),
        
        const Text('Do you have collateral?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        ...['Yes', 'No'].map((option) {
          return RadioListTile<String>(
            title: Text(option),
            value: option,
            groupValue: _hasCollateral,
            onChanged: (value) => setState(() => _hasCollateral = value!),
            activeColor: const Color(0xFF9C27B0),
          );
        }),
        
        const SizedBox(height: 30),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: Colors.blue.shade700),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'A good credit score (750+) increases loan approval chances',
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Step 5 - Bank Details
  Widget _buildStep5BankDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Bank Details',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 25),
        
        const Text('Bank Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _bankNameController,
          decoration: _inputDecoration('Enter bank name', Icons.account_balance),
          validator: (value) => value == null || value.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 20),
        
        const Text('Account Number', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _accountNumberController,
          keyboardType: TextInputType.number,
          decoration: _inputDecoration('Enter account number', Icons.numbers),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Required';
            if (value.length < 9) return 'Invalid account number';
            return null;
          },
        ),
        const SizedBox(height: 20),
        
        const Text('IFSC Code', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        TextFormField(
          controller: _ifscCodeController,
          textCapitalization: TextCapitalization.characters,
          decoration: _inputDecoration('Enter IFSC code', Icons.code),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Required';
            if (value.length != 11) return 'Invalid IFSC code';
            return null;
          },
        ),
      ],
    );
  }

  // Step 6 - Review and Submit
  Widget _buildStep6Review() {
    _checkEligibility();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Review Your Application',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 25),
        
        // Eligibility Status
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _isEligible
                  ? [const Color(0xFF4CAF50), const Color(0xFF66BB6A)]
                  : [const Color(0xFFFF9800), const Color(0xFFFFB74D)],
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Icon(
                _isEligible ? Icons.check_circle : Icons.warning_amber,
                color: Colors.white,
                size: 40,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isEligible ? 'Eligible' : 'Under Review',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _isEligible
                          ? 'You meet the eligibility criteria!'
                          : 'Our team will review your application',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        
        _reviewSection('Loan Details', [
          _reviewItem('Loan Type', _selectedLoanType),
          _reviewItem('Loan Amount', '₹${_loanAmountController.text}'),
          _reviewItem('Tenure', _selectedTenure),
          _reviewItem('Monthly EMI', '₹${_monthlyEMI.toStringAsFixed(2)}'),
        ]),
        
        _reviewSection('Personal Information', [
          _reviewItem('Name', '${_firstNameController.text} ${_lastNameController.text}'),
          _reviewItem('Email', _emailController.text),
          _reviewItem('Phone', _phoneController.text),
        ]),
        
        _reviewSection('Employment', [
          _reviewItem('Status', _employmentStatus),
          _reviewItem('Employer', _employerNameController.text),
          _reviewItem('Monthly Income', '₹${_monthlyIncomeController.text}'),
        ]),
        
        _reviewSection('Financial', [
          _reviewItem('Credit Score', _creditScoreController.text),
          _reviewItem('Existing EMIs', '₹${_existingLoansController.text}'),
        ]),

        _reviewSection('Bank Details', [
          _reviewItem('Bank Name', _bankNameController.text),
          _reviewItem('Account No.', _accountNumberController.text),
          _reviewItem('IFSC', _ifscCodeController.text),
        ]),
      ],
    );
  }

  Widget _reviewSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9C27B0),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: items,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _reviewItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color(0xFF9C27B0)),
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF9C27B0), width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }
}
