import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          // Header Section
          Container(
            color: const Color(0xFFFDF4D0), // Light cream background
            padding: const EdgeInsets.symmetric(vertical: 20),
            width: double.infinity,
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                    "https://i.ibb.co/x3Vq4Zp/sample-profile.jpg",
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Moumita Hossain",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const Text(
                  "moumita.hossain.bd@gmail.com",
                  style: TextStyle(fontSize: 13, color: Colors.black87),
                ),
                const SizedBox(height: 12),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.indigo.shade700,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    children: const [
                      Text(
                        "Total Accounting",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 6),
                      Divider(color: Colors.white54, height: 1),
                      SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Credit(+)", style: TextStyle(color: Colors.white)),
                          Text("35,400", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      SizedBox(height: 2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Debit(-)", style: TextStyle(color: Colors.white)),
                          Text("63,961", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      SizedBox(height: 2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Balance:", style: TextStyle(color: Colors.white)),
                          Text("-28,561", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 10),
              children: [
                _drawerItem(Icons.cloud_upload, "Online Backup", Colors.green),
                _drawerItem(Icons.language, "Change Language", Colors.purple),
                _drawerItem(Icons.currency_exchange, "Change Currency", Colors.blue),
                _drawerItem(Icons.calendar_month, "Date Wise Transaction", Colors.pink),
                _drawerItem(Icons.picture_as_pdf, "PDF Files", Colors.orange),
                _drawerItem(Icons.star, "👑 Remove Ads & Get Pro 👑", Colors.amber.shade700),
                _drawerItem(Icons.apps, "Get More Apps", Colors.blueGrey),
                _drawerItem(Icons.share, "Share", Colors.green),
                _drawerItem(Icons.privacy_tip, "Privacy Policy", Colors.deepPurple),
              ],
            ),
          ),

          // Logout Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text(
                  "LOGOUT",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 1.2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, Color color) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      onTap: () {},
    );
  }
}
