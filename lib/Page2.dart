import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEDE7DF),
      appBar: AppBar(
        backgroundColor: const Color(0xffEDE7DF),
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // 🔹 PROFILE
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('images/fotoprofil.jpg'),
            ),
            const SizedBox(height: 10),
            const Text(
              'Wowo Subinto',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            _buildCard(
              title: "About",
              content:
                  "Seorang petani sawit yang ada di sumatra yang lahannya beribu-ribu hektar dan mempunyai perusahan yaitu PT.MBGSEHATWOWO",
              color: const Color.fromARGB(255, 250, 175, 0),
            ),


            _buildCard(
              title: "History",
              content:
                  "Lahir di jakarta dulu pas kecil sering dikasih sawit jadi gedenya penyawit handal dan menjadi petani sawit yang punya lahan sawit di sumatra dan juga mempunyai impian membagi MBG agar orang-orang lebih sehat dan bugar.",
              color: Colors.white,
            ),


            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 5)
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 97, 97, 97),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Skill",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _skillItem(" Handal Dalam hal nyawit menyawit"),
                  _skillItem("Mempunyai 19JT lapangan pekerjaan"),
                  _skillItem("Sering bagi-bagi MBG"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 CARD WIDGET (biar reusable)
  Widget _buildCard({
    required String title,
    required String content,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(content),
        ],
      ),
    );
  }

  // 🔹 SKILL ITEM
  Widget _skillItem(String text) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}