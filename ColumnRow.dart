import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Columnrow extends StatelessWidget {
  Columnrow({super.key});

  final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "OVO",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.local_offer, color: Colors.white, size: 18),
                        SizedBox(width: 5),
                        Text("Promo", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            //GARIS LENGKUNG PEMISAH 
            Container(
              margin: EdgeInsets.symmetric(vertical: 20),
              height: 1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.white],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              ),
            ),

            //OVO CASH CARD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.deepPurpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  image: DecorationImage(
                    image: AssetImage("assets/bg-ovo.jpeg"),
                    fit: BoxFit.cover,
                    opacity: 0.6,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "OVO Cash",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          "Total Saldo",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.remove_red_eye,
                          color: Colors.white,
                          size: 16,
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Rp. 1.000.000",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 16,
                                color: Colors.yellowAccent,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "20.000 Points",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // BUTTON ROW (TOP UP, TRANSFER, ETC.)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _iconButton(Icons.add, "Add"),
                        _iconButton(Icons.send, "Send"),
                        _iconButton(Icons.money, "Money"),
                        _iconButton(Icons.history, "History"),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            //TAB MENU : FAVORIT, PILIHAN, TAGIHAN, ASURANSI
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _tabItem("Favorit", isActive: true),
                  _tabItem("Pilihan"),
                  _tabItem("Tagihan"),
                  _tabItem("Asuransi"),
                ],
              ),
            ),

            //GRID MENU ICONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                childAspectRatio: 0.8,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                children: [
                  _menuItem(
                    Icons.savings,
                    "Nabung by\nSuperbank",
                    isNew: true,
                    fontFamily: '',
                  ),
                  _menuItem(
                    Icons.smartphone,
                    "Pulsa/Paket\nData",
                    fontFamily: '',
                  ),
                  _menuItem(Icons.flash_on, "PLN", fontFamily: ''),
                  _menuItem(Icons.water_drop, "Air PDAM", fontFamily: ''),
                  _menuItem(
                    Icons.health_and_safety,
                    "BPJS\nKesehatan",
                    fontFamily: '',
                  ),
                  _menuItem(Icons.wifi, "Internet &\nTV Kabel", fontFamily: ''),
                  _menuItem(
                    Icons.receipt_long,
                    "Angsuran\nKredit",
                    fontFamily: '',
                  ),
                  _menuItem(
                    Icons.account_balance_wallet,
                    "Uang\nElektronik",
                    fontFamily: '',
                  ),
                ],
              ),
            ),

            //PROMO BANNER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset("assets/promo-ovo.jpg", fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      ),

      //BOTTOM NAVIGATION
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: _currentIndex,
        builder: (context, index, _) {
          return BottomNavigationBar(
            currentIndex: index,
            onTap: (newIndex) {
              _currentIndex.value = newIndex;
            },
            items: [
              BottomNavigationBarItem(icon: _buildBottomNavItem(Icons.home, index == 0), label: "Home", ),
              BottomNavigationBarItem(icon: _buildBottomNavItem(Icons.account_balance_wallet, index == 1), label: "Finance"),
              BottomNavigationBarItem(icon: _buildBottomNavItem(Icons.qr_code, index == 2, isCircle: true), label: "Pay"),
              BottomNavigationBarItem(icon: _buildBottomNavItem(Icons.mail, index == 3), label: "Inbox"),
              BottomNavigationBarItem(icon: _buildBottomNavItem(Icons.person, index == 4), label: "Profile"),
            ],
            unselectedItemColor: Colors.grey[700],
            selectedItemColor: Colors.deepPurple,
            showUnselectedLabels: true,
          );
        },
      ),
    );
  }

  //FUNGSI UNTUK MEMBANGUN ICON DI BOTTOM
  Widget _buildBottomNavItem(IconData icon, bool isActive, {bool isCircle = false}) {
    return Container(
      decoration: isActive
      ? BoxDecoration(
        color: Colors.deepPurple,
        borderRadius: BorderRadius.circular(50),
      )
      : null,
    padding: EdgeInsets.all(8),
    child: Icon(
      icon,
      color: isActive ? Colors.white : Colors.black54,
      size: isCircle ? 30 : 24,
    ),
  );
}

  //TAB ITEM WIDGET
  Widget _tabItem(String title, {bool isActive = false}) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive ? Colors.deepPurple : Colors.black54,
          ),
        ),
        if (isActive)
          Container(
            margin: EdgeInsets.only(top: 4),
            height: 3,
            width: 40,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    );
  }

  //MENU GRID ITEM
  Widget _menuItem(
    IconData icon,
    String title, {
    bool isNew = false,
    required String fontFamily,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.grey[200],
              child: Icon(icon, size: 28),
            ),
            if (isNew)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    "New",
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 6),
        Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  //REUSEABLE WIDGET FOR ICON + LABEL
  Widget _iconButton(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Colors.white,
          child: Icon(icon, color: Colors.deepPurple),
        ),
        SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
