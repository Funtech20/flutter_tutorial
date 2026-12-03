import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:rent_app/home/my_bank/ProfileScreen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final space = const SizedBox(height: 15);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Funtech Bank Account',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 9, 176, 73),
          actions: [
            Icon(Iconsax.notification, color: Colors.white),
            SizedBox(width: 10),
          ],
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(16.0),
            width: double.infinity,
            // height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/bg2.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: .start,
              crossAxisAlignment: .start,
              children: [
                // Welcome and profile section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good Morning! 👋',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Welcome back',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey.shade900,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),

                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Profilescreen(),
                          ),
                        );
                      },
                      child: const CircleAvatar(
                        radius: 25,
                        backgroundColor: Color.fromRGBO(128, 215, 201, 1),
                        backgroundImage: AssetImage('images/profile.png'),
                      ),
                    ),
                  ],
                ),
                space,

                // Balance Card Section
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF166534),
                        Color(0xFF22C55E),
                        Color(0xFF4ADE80),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.25),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.account_balance_wallet_outlined,
                                color: Colors.white70,
                                size: 18,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Available Balance',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 12),

                          Text(
                            '₦250,000,000',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),

                          SizedBox(height: 16),

                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.15),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Acc: 0123434347',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    letterSpacing: 1,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(
                                  Icons.copy,
                                  color: Colors.white70,
                                  size: 14,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      Container(
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                          ),
                        ),
                        child: Icon(
                          Iconsax.wallet_add4,
                          size: 34,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                space,
                // Quick Action
                Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey.shade900,
                    letterSpacing: 0.3,
                  ),
                ),
                space,

                // Quick Actions Items
                Row(
                  mainAxisAlignment: .spaceAround,
                  children: [
                    // Item 1 - Transfer
                    Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Color(0xFFE8F1FF),
                        border: Border.all(color: Color(0xFFD5E5FF)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.06),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      
                      child: Column(
                        mainAxisAlignment: .spaceAround,
                        children: [
                          Icon(
                            Iconsax.money_send,
                            color: Color(0xFF2563EB),
                            size: 30,
                          ),
                          Text(
                            'Transfer',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Item 2 - Airtime
                    Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Color(0xFFE6F7EE),
                        border: Border.all(color: Color(0xFFC8EAD5)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.06),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: .spaceAround,
                        children: [
                          Icon(
                            Iconsax.call,
                            color: Color(0xFF16A34A),
                            size: 30,
                          ),
                          Text(
                            'Airtime',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF166534),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Item 3 - Data
                    Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Color(0xFFFFF4E5),
                        border: Border.all(color: Color(0xFFFFE1B5)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.06),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: .spaceAround,
                        children: [
                          Icon(
                            Iconsax.wifi,
                            color: Color(0xFFF59E0B),
                            size: 30,
                          ),
                          Text(
                            'Data',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF92400E),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Item 4 - Bills
                    Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Color(0xFFF1EAFE),
                        border: Border.all(color: Color(0xFFE0D2FC)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.06),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: .spaceAround,
                        children: [
                          Icon(
                            Iconsax.receipt_2,
                            color: Color(0xFF9333EA),
                            size: 30,
                          ),
                          Text(
                            'Bills',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF6B21A8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                space,
                // Quick Action
                Text(
                  'Recent Transactions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey.shade900,
                    letterSpacing: 0.3,
                  ),
                ),
                space,
                // Transaction 1 - Money Received
                Container(
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Color(0xFFE6F7EE),
                    border: Border.all(color: Color(0xFFC8EAD5)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.06),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: .spaceEvenly,
                    children: [
                      Icon(
                        Iconsax.arrow_down_2,
                        color: Color(0xFF16A34A),
                        size: 26,
                      ),
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Money Received',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            'Today, 9:30 AM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      Text(
                        '+₦50,000',
                        style: TextStyle(
                          color: Color(0xFF16A34A),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),

                space,

                // Transaction 2 - Money Sent
                Container(
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Color(0xFFFFEEEE),
                    border: Border.all(color: Color(0xFFFACACA)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.06),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: .spaceEvenly,
                    children: [
                      Icon(
                        Iconsax.arrow_up_3,
                        color: Color(0xFFDC2626),
                        size: 26,
                      ),
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Money Sent',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            'Today, 11:45 AM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      Text(
                        '-₦20,000',
                        style: TextStyle(
                          color: Color(0xFFDC2626),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),

                space,

                // Transaction 3 - Bill Payment
                Container(
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Color(0xFFFFF4E5),
                    border: Border.all(color: Color(0xFFFFE1B5)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withAlpha(5),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: .spaceEvenly,
                    children: [
                      Icon(
                        Iconsax.receipt_2,
                        color: Color(0xFFF59E0B),
                        size: 26,
                      ),
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Electricity Bill',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            'Yesterday, 4:20 PM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      Text(
                        '-₦15,000',
                        style: TextStyle(
                          color: Color(0xFFF59E0B),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
