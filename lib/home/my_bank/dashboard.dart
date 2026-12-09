import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:rent_app/home/list_view/gridview.dart';
import 'package:rent_app/home/my_bank/ProfileScreen.dart';
import 'package:rent_app/home/my_bank/gridviewbuilder.dart';
import 'package:rent_app/home/my_bank/listviewbuild.dart';
import 'package:rent_app/home/my_bank/modeldata2.dart';
import 'package:rent_app/student/screenview.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final space = const SizedBox(height: 15);
  final space2 = const SizedBox(width: 10);
  final List<String> _sex = ['Male', 'Female', 'None'];
  String? _selectedItem;

  bool _isVisible = true;

  void _isBalanceHiddle() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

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
                image: AssetImage('assets/images/bg2.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                        backgroundImage: AssetImage(
                          'assets/images/profile.png',
                        ),
                      ),
                    ),
                  ],
                ),
                space,

                // Balance Card Section
                MaterialButton(
                  padding: EdgeInsets.zero,
                  minWidth: double.infinity,
                  elevation: 0,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ScreenShow(),
                      ),
                    );
                  },
                  child: Container(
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
                          color: Colors.green.withValues(alpha: 0.25),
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
                                //    space2,
                                IconButton(
                                  onPressed: _isBalanceHiddle,
                                  icon: Icon(
                                    Iconsax.eye_slash,
                                    color: Colors.black,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 12),

                            Text(
                              _isVisible == false ? '₦250,000,000' : 'XXXXXXX',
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
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.15),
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
                            color: Colors.white.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.2),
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
                ),
                space,

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(Colors.amber),
                      shape: MaterialStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                    ),

                    onPressed: null,
                    child: Text('Login'),
                  ),
                ),
                space,
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        label: Text('Click '),
                        icon: Icon(Icons.ac_unit),
                      ),
                    ),
                    space2,
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: Text('Click here'),
                      ),
                    ),
                    space2,
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: Icon(Icons.ac_unit),
                        onPressed: () {},
                        label: Text('data'),
                      ),
                    ),
                  ],
                ),

                DropdownButton<String>(
                  padding: EdgeInsets.all(8),
                  menuWidth: 100,

                  value: _selectedItem,
                  hint: Text('Select your sex'),
                  //     icon: Icon(Icons.person_2_outlined),
                  iconSize: 50,
                  isExpanded: true,
                  items: _sex.map((a) {
                    return DropdownMenuItem<String>(value: a, child: Text(a));
                  }).toList(),
                  onChanged: (String? newVale) {
                    setState(() => _selectedItem = newVale);
                  },
                ),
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
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Handle grid View Screem navigation here
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GridViewScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0xFFE8F1FF),
                            border: Border.all(color: Color(0xFFD5E5FF)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withValues(alpha: 0.06),
                                blurRadius: 8,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: .spaceAround,
                            children: [
                              Icon(
                                Iconsax.arrow_up_1,
                                color: Color(0xFF2563EB),
                                size: 30,
                              ),
                              Text(
                                'Grid View',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1E3A8A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Item 2 - Airtime
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Handle Airtime navigation here
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ListViewBuilderScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0xFFE6F7EE),
                            border: Border.all(color: Color(0xFFC8EAD5)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withValues(alpha: 0.06),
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
                                'List View Builder',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF166534),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Item 3 - Data
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Handle Data navigation here
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const GridViewBuilderScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0xFFFFF4E5),
                            border: Border.all(color: Color(0xFFFFE1B5)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.orange.withValues(alpha: 0.06),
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
                                'Grid View Builder',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF92400E),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Item 4 - Bills
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Color(0xFFF1EAFE),
                          border: Border.all(color: Color(0xFFE0D2FC)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purple.withValues(alpha: 0.06),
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
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount:
                      modelData2.length, // Number of transactions to display
                  itemBuilder: (context, index) {
                    final transaction = modelData2[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green.shade100,
                        child: Icon(transaction.icon, color: Colors.green),
                      ),
                      title: Text(transaction.title),
                      subtitle: Text(transaction.subtitle),
                      trailing: Text(
                        '£${transaction.amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
                // Add more transactions as needed
              ],
            ),
          ),
        ),
      ),
    );
  }
}
