import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'booking_success.dart'; // Sesuaikan dengan nama file Anda

class QrisPaymentDetail extends StatelessWidget {
  const QrisPaymentDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "QRIS Payment",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            // Payment Amount Section
            Text(
              "Payment Amount",
              style: GoogleFonts.poppins(color: Colors.grey),
            ),
            Text(
              "Rp 125.000",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            // QR Code Image Placeholder
            Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset(
               'assets/images/qr.jpeg',
                width: 150,
                height:150,
              ), // Ganti dengan Image.asset(...)
            ),

            const SizedBox(height: 20),
            Text(
              "Scan to pay",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),
            Text(
              "Please scan the QR code above using your preferred mobile banking app.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.grey),
            ),

            const SizedBox(height: 20),
            Text(
              "Open your mobile banking app to complete the transaction.",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 40),

            // "I have paid" Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BookingSuccess(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  "I have paid",
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
