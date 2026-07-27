import 'package:ecommerce_app/presentation/admin/screens/admin_underwriting_page.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'edit_user_page.dart';
import '../investor/investor_loanpoint_dashboard.dart';

class UserListView extends StatelessWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('Users').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const CircularProgressIndicator();

        final users = snapshot.data!.docs;

        return ListView.builder(
          itemCount: users.length,
          itemBuilder: (_, index) {
            final user = users[index];
            final data = user.data() as Map<String, dynamic>;

            return ListTile(
              title: Text(
                '${data['firstName']} ${data['lastName']}',
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                data['email'],
                style: const TextStyle(color: Colors.white70),
              ),

              // ⭐ TWO ACTION BUTTONS
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 1️⃣ Edit User
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              EditUserPage(userId: user.id, userData: data),
                        ),
                      );
                    },
                  ),

                  // 2️⃣ LoanPoint Dashboard
                  IconButton(
                    icon: const Icon(
                      Icons.assessment,
                      color: Colors.deepPurpleAccent,
                    ),
                    tooltip: 'Loan Eligibility Dashboard',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AdminInvestorLoanPointDashboard(
                            investorId: user.id,
                          ),
                        ),
                      );
                    },
                  ),

                  //  Loan Underwriting Dashboard
                  IconButton(
                    icon: const Icon(Icons.rule, color: Colors.orangeAccent),
                    tooltip: 'Underwriting',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              AdminUnderwritingPage(investorId: user.id),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
