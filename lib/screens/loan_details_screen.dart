import 'package:flutter/material.dart';

class LoanDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> loan;

  const LoanDetailsScreen({super.key, required this.loan});

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = loan['status'] ?? 'Pending';
    final statusColor = _getStatusColor(status);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Loan Details', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF8B3A9C),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header with Amount and Status
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(
                color: Color(0xFF8B3A9C),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Text(
                    loan['type'] ?? 'Personal Loan',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '₹${loan['amount']}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status.toUpperCase(),
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Details List
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _DetailCard(
                    title: 'Application Details',
                    children: [
                      _DetailRow(
                        icon: Icons.calendar_today,
                        label: 'Applied Date',
                        value: loan['date'] != null 
                            ? loan['date'].toString().substring(0, 10) 
                            : 'N/A',
                      ),
                      const Divider(),
                      _DetailRow(
                        icon: Icons.tag,
                        label: 'Application ID',
                        value: loan['id'] != null 
                            ? 'LN${loan['id'].toString().substring(7)}' 
                            : 'N/A',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _DetailCard(
                    title: 'Loan Terms',
                    children: [
                      _DetailRow(
                        icon: Icons.timer,
                        label: 'Tenure',
                        value: '${loan['tenure']} Months',
                      ),
                      const Divider(),
                      _DetailRow(
                        icon: Icons.account_balance_wallet,
                        label: 'Monthly EMI',
                        value: '₹${loan['emi']}',
                        valueColor: const Color(0xFF8B3A9C),
                        isBold: true,
                      ),
                      const Divider(),
                      _DetailRow(
                        icon: Icons.description,
                        label: 'Purpose',
                        value: loan['purpose'] ?? 'Not specified',
                      ),
                    ],
                  ),
                  if (loan['bankName'] != null) ...[
                    const SizedBox(height: 20),
                    _DetailCard(
                      title: 'Disbursement Details',
                      children: [
                        _DetailRow(
                          icon: Icons.account_balance,
                          label: 'Bank Name',
                          value: loan['bankName'],
                        ),
                        const Divider(),
                        _DetailRow(
                          icon: Icons.numbers,
                          label: 'Account Number',
                          value: loan['accountNumber'],
                        ),
                        const Divider(),
                        _DetailRow(
                          icon: Icons.code,
                          label: 'IFSC Code',
                          value: loan['ifsc'],
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DetailCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.grey.shade600, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    color: valueColor ?? Colors.black87,
                    fontSize: 16,
                    fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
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
