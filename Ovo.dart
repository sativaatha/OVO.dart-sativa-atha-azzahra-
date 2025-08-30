import 'package:flutter/material.dart';

class OvoColumnRow extends StatelessWidget {
  const OvoColumnRow ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://grafologiindonesia.com/wp-content/uploads/2022/10/background-ungu-campur-Medium.jpg'
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Padding(padding: const EdgeInsets.all(18.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:[
                Text(
                  "OVO",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 82, 3, 128),
                    ),
                     ),
                     Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 82, 3, 128),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.discount_outlined, color: Colors.white),
                          SizedBox(width: 5),
                          Text("Promo", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                     ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
              image: DecorationImage(image: NetworkImage('https://cdn.pixabay.com/photo/2017/05/25/20/06/background-2344222_960_720.png'),
              fit: BoxFit.cover,
              ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("OVO Cash", style: TextStyle(color: Colors.white)),
                  Row(
                    children: [
                      Text(
                        'Total Saldo',
                        style: TextStyle(color: Colors.white),
                      ),
                      Icon(Icons.visibility_off_outlined, color: Colors.white, size: 18,),
                    ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:[
                        Text(
                          'Rp.2.000.000',
                          style: TextStyle(color: Colors.white),
                        ),
                        Container(
                          child: Text(
                            '2.500 Points',
                            style: TextStyle( color: Color.fromARGB(255, 82, 3, 128),
                            ),
                          ),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ],
                      
                    ),
                ]),
              
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const[
                _QuickMenu(icon: Icons.add, label: 'Top Up'),
                _QuickMenu(icon: Icons.send, label: 'Transfer'),
                _QuickMenu(icon: Icons.qr_code_scanner, label: 'Scan'),
                _QuickMenu(icon: Icons.history, label: 'history'),
              ],
            ),
            ),
            const SizedBox(height: 20),

          Padding (
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image:NetworkImage(
                    'https://i0.wp.com/goodmoney.id/wp-content/uploads/2021/09/OVO-99.jpg?fit=960%2C480&ssl=1' ),
                    fit: BoxFit.cover,
                  ),
              ),
            ),
            ),
            const SizedBox(height: 20,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const[
                  Text('Favorite', style: TextStyle(
                    fontWeight: FontWeight.bold, color: Color.fromARGB(155, 82, 3, 128))),
                    Text('Pilihan Lain'),
                    Text('Grab'),
                    Text('Finansial'),
                ],
              ),
              ),

              const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: const [
                   _MenuItem(icon: Icons.account_balance, label: 'Nabung by Superbank'),
                   _MenuItem(icon: Icons.request_page, label: 'Pinjaman'),
                   _MenuItem(icon: Icons.credit_card, label: 'Uang Elektronik'),
                   _MenuItem(icon: Icons.assignment, label: 'Angsuran Kredit'),
                   _MenuItem(icon: Icons.phone_android, label: 'Pulsa/Pket Data'),
                   _MenuItem(icon: Icons.bolt, label: 'PLN'),
                   _MenuItem(icon: Icons.tv, label: 'TV Kabel & Internet'),
                   _MenuItem(icon: Icons.water_drop, label: 'PDAM'),
                ],
              ),
              ),
              const SizedBox(height: 30),
          ],
          ),
          
      )

    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MenuItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: const Color.fromARGB(225, 82, 3, 128),
          radius: 25,
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _QuickMenu extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickMenu({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 82, 3, 128),
          radius: 25,
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}