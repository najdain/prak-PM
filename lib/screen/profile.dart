import 'package:flutter/material.dart';
import 'package:prak_pm/components/profile_widget/menu_list.dart';
import 'package:prak_pm/screen/item_list.dart';

class ProfileScreen extends StatelessWidget{
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //TODO : Implement build
    return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 70,),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white, // ikon panah putih
                      ),
                    ),
                    const Text(
                      'Profil',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.white, // tulisan putih
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.edit,
                        color: Colors.white, // ikon edit putih
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 19,),
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: 1116 - 317 - 70,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30)
                      )
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 7,),
                      Container(
                        width: 97,
                        height: 99,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Image.asset('assets/images/pp.png'),
                      ),
                      Text(
                        'Timothy Manuel Chandra',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'timothymanuel@students.usu.ac.id',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black.withOpacity(.6)
                        ),
                      ),
                      const SizedBox(height: 26,),
                      Container(
                          width: 372,
                          height: 68,
                          padding: EdgeInsets.symmetric(horizontal: 22),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                    offset: Offset(0, 4),
                                    blurRadius: 4,
                                    color: Colors.black.withOpacity(.24)
                                )
                              ]
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // const SizedBox(width: 22,),
                              Image.asset('assets/images/coin-icon.png'),
                              const SizedBox(width: 5,),
                              Row(
                                children: [
                                  Text(
                                    '9999',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 20
                                    ),
                                  ),
                                  Text(
                                    'E-Point',
                                    style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500
                                    ),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                              Container(
                                width: 2,
                                height: 46,
                                color: Colors.black.withOpacity(.6),
                              ),
                              Container(
                                width: 126,
                                height: 45,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF009421),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12)
                                    ),
                                  ),
                                  child: Text('Tukarkan'),
                                ),
                              ),
                            ],
                          )
                      ),
                      const SizedBox(height: 25,),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          child: ListView(
                            children: [
                              MenuList(
                                  title: 'Histori Transaksi',
                                  image: 'assets/images/histori.png'
                              ),
                              // Tugas — DIBUNGKUS GestureDetector
                              Padding(
                                padding: const EdgeInsets.only(top: 12),   // <-- ini yang menurunkan Tugas
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const ItemListScreen(),
                                      ),
                                    );
                                  },
                                  child: MenuList(
                                    title: 'Tugas',
                                    image: 'assets/images/tugas.png',
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              MenuList(
                                  title: 'Peringkat',
                                  image: 'assets/images/peringkat.png'
                              ),

                              const SizedBox(height: 10,),
                              MenuList(
                                  title: 'Notifikasi',
                                  image: 'assets/images/notifikasi.png'
                              ),
                              const SizedBox(height: 10,),
                              MenuList(
                                  title: 'Kebijakan Privasi',
                                  image: 'assets/images/privasi.png'
                              ),

                              const SizedBox(height: 10,),
                              MenuList(
                                  title: 'Medali-Ku',
                                  image: 'assets/images/medali.png'
                              ),
                              const SizedBox(height: 10,),
                              MenuList(
                                  title: 'Ganti Password',
                                  image: 'assets/images/password.png'
                              ),
                              const SizedBox(height: 10,),
                              MenuList(
                                  title: 'Pusat Bantuan',
                                  image: 'assets/images/bantuan.png'
                              ),
                              const SizedBox(height: 10,),
                              MenuList(
                                  title: 'Log Out',
                                  image: 'assets/images/logout.png'
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        )
    );
  }
}