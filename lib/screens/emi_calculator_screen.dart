import 'package:flutter/material.dart';
import 'dart:math';

class EmiCalculatorScreen extends StatefulWidget {
  const EmiCalculatorScreen({super.key});

  @override
  State<EmiCalculatorScreen> createState() => _EmiCalculatorScreenState();
}

class _EmiCalculatorScreenState extends State<EmiCalculatorScreen> {
  double _amount = 500000;
  double _rate = 10.5;
  double _tenure = 5; // in years

  double _emi = 0;
  double _totalInterest = 0;
  double _totalPayment = 0;

  @override
  void initState() {
    super.initState();
    _calculateEmi();
  }

  void _calculateEmi() {
    double r = _rate / 12 / 100;
    double n = _tenure * 12;

    double emi = (_amount * r * pow(1 + r, n)) / (pow(1 + r, n) - 1);
    
    setState(() {
      _emi = emi;
      _totalPayment = emi * n;
      _totalInterest = _totalPayment - _amount;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EMI Calculator', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF8B3A9C),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Result Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(
                color: Color(0xFF8B3A9C),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  const Text(
                    'Monthly EMI',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '₹${_emi.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _ResultItem(
                        label: 'Principal',
                        value: '₹${(_amount / 100000).toStringAsFixed(1)}L',
                      ),
                      Container(width: 1, height: 40, color: Colors.white24),
                      _ResultItem(
                        label: 'Interest',
                        value: '₹${(_totalInterest / 100000).toStringAsFixed(1)}L',
                      ),
                      Container(width: 1, height: 40, color: Colors.white24),
                      _ResultItem(
                        label: 'Total',
                        value: '₹${(_totalPayment / 100000).toStringAsFixed(1)}L',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Inputs
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _SliderInput(
                    label: 'Loan Amount',
                    value: _amount,
                    min: 10000,
                    max: 5000000,
                    divisions: 100,
                    prefix: '₹',
                    suffix: '',
                    onChanged: (val) {
                      setState(() => _amount = val);
                      _calculateEmi();
                    },
                  ),
                  const SizedBox(height: 20),
                  _SliderInput(
                    label: 'Interest Rate',
                    value: _rate,
                    min: 5,
                    max: 20,
                    divisions: 150,
                    prefix: '',
                    suffix: '%',
                    onChanged: (val) {
                      setState(() => _rate = val);
                      _calculateEmi();
                    },
                  ),
                  const SizedBox(height: 20),
                  _SliderInput(
                    label: 'Tenure (Years)',
                    value: _tenure,
                    min: 1,
                    max: 30,
                    divisions: 29,
                    prefix: '',
                    suffix: ' Years',
                    onChanged: (val) {
                      setState(() => _tenure = val);
                      _calculateEmi();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultItem extends StatelessWidget {
  final String label;
  final String value;

  const _ResultItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _SliderInput extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String prefix;
  final String suffix;
  final Function(double) onChanged;

  const _SliderInput({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.prefix,
    required this.suffix,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$prefix${value.toStringAsFixed(value % 1 == 0 ? 0 : 1)}$suffix',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8B3A9C),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFF8B3A9C),
              inactiveTrackColor: const Color(0xFFE1BEE7),
              thumbColor: const Color(0xFF8B3A9C),
              overlayColor: const Color(0xFF8B3A9C).withOpacity(0.2),
              trackHeight: 4,
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$prefix${min.toInt()}$suffix',
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
              Text(
                '$prefix${max.toInt()}$suffix',
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
