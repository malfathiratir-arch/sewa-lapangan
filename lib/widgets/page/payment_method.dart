import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'qris_payment.dart'; // Sesuaikan dengan nama file Anda
class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Payment method",
          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        automaticallyImplyLeading: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 28),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Choose Payment",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "select your preferred payment methord",
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade500, width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey,
                          ),
                          child: Center(child: Icon(Icons.wallet, size: 20)),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "pay on location",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              "cash payment",
                              style: GoogleFonts.poppins(
                                color: Colors.grey.shade500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        
                      ],
                    ),
                    SizedBox(
                      height: 20,
                      child: Divider(
                        color: Colors.grey.shade500,
                        thickness: 1.5,
                      ),
                    ),

                    Text(
                      "pay with cash when you arrive at the location",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
               
              ),
              SizedBox(height: 20), // TAMBAHKAN DI SINI
                  Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade500, width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey,
                          ),
                          child: Center(child: Icon(Icons.qr_code_scanner_outlined, size: 20)),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "pay via qris",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              "Qris payment",
                              style: GoogleFonts.poppins(
                                color: Colors.grey.shade500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                      child: Divider(
                        color: Colors.grey.shade500,
                        thickness: 1.5,
                      ),
                    ),

                    Text(
                      "pay with cash when you arrive at the location",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20), // TAMBAHKAN DI SINI
               Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25)
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 
                  Icon(Icons.info),
                  SizedBox(width: 8,),
                  Expanded(child: Column(
                     crossAxisAlignment:CrossAxisAlignment.start,
                    children: [
                      Text("booking policy",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                      ),),
                      SizedBox(height: 5,),
                      Text(
                        "free cancellation up to 5 hours",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey.shade600
                        ),
                      ),
                      
                    ],
                  ))
                ],
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.black, // Warna tombol
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    onPressed: () {
      // Logika navigasi ke halaman berikutnya
Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const QrisPaymentDetail()),
  );    },
    child: Text(
      "Continue",
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
),
SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
