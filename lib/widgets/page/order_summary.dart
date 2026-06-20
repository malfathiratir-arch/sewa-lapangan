import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_flutter_login/widgets/button.dart';
import 'package:project_flutter_login/widgets/page/payment_method.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Order Summary",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        automaticallyImplyLeading: true,
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black, // Warna icon back dan text otomatis hitam
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  // Judul Lapangan
                  Text(
                    "Basket Ball Court A",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Indoor || Air Conditioned",
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Detail Tanggal
                  Row(
                    children: [
                      const Icon(Icons.date_range_rounded, size: 20, color: Colors.black87),
                      const SizedBox(width: 10),
                      Text("Date", style: GoogleFonts.poppins(color: Colors.grey.shade600)),
                      const Spacer(),
                      Text("Today, Apr 20", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(thickness: 1),
                  ),

                  // Detail Durasi
                  Row(
                    children: [
                      const Icon(Icons.hourglass_bottom, size: 20, color: Colors.black87),
                      const SizedBox(width: 10),
                      Text("Duration", style: GoogleFonts.poppins(color: Colors.grey.shade600)),
                      const Spacer(),
                      Text("2 Hours", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(thickness: 1),
                  ),

                  // Detail Harga per Jam
                  Row(
                    children: [
                      const Icon(Icons.payments_outlined, size: 20, color: Colors.black87),
                      const SizedBox(width: 10),
                      Text("Price per Hour", style: GoogleFonts.poppins(color: Colors.grey.shade600)),
                      const Spacer(),
                      Text("Rp 100.000", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(thickness: 1),
                  ),

                  // Subtotal
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Subtotal", style: GoogleFonts.poppins(color: Colors.grey.shade600)),
                      Text("Rp 200.000", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Service Fee
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Service Fee", style: GoogleFonts.poppins(color: Colors.grey.shade600)),
                      Text("Rp 5.000", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Garis tebal pemisah Total
                  const Divider(thickness: 1.5, color: Colors.black),
                  const SizedBox(height: 10),

                  // TOTAL PAYMENT
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Payment",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Rp 205.000",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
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
            Spacer(),
            CustomButton(textButton: "Choose Payment method", onPressedButton: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => PaymentMethod()));
            })       ],
        ),
      ),
    );
  }
}