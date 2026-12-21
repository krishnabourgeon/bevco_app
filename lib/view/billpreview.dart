// // import 'dart:async';
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // // import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
// // // import 'package:flutter_thermal_printer/utils/printer.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:intl/intl.dart' show DateFormat;
// // import 'package:kiosk/color_pallatte.dart';
// // import 'package:kiosk/extension.dart';
// // import 'package:kiosk/fontpallate.dart';
// // import 'package:kiosk/models/save_bill_body.dart';
// // import 'package:kiosk/print_service.dart';
// // import 'package:kiosk/provider/homeprovider.dart';
// // import 'package:kiosk/services/helpers.dart';
// // import 'package:kiosk/services/provider_helper_class.dart';
// // import 'package:kiosk/view/encrypt.dart';
// // import 'package:kiosk/view/homepage.dart';
// // import 'package:provider/provider.dart';

// // // import 'package:razorpay_flutter/razorpay_flutter.dart';

// // class PreviewScreen extends StatefulWidget {
// //   const PreviewScreen({super.key,this.lanid});
// //   final int? lanid;
// //   @override
// //   State<PreviewScreen> createState() => _PreviewScreenState();
// // }

// // class _PreviewScreenState extends State<PreviewScreen> {
// //  //  bool kSkipPaymentAndPrint = true; // set false for production
// //   final ValueNotifier<bool> isEnabled = ValueNotifier<bool>(false);
// //   // final _flutterThermalPrinterPlugin = FlutterThermalPrinter.instance;

// //   // List<Printer> printers = [];
// //   // Printer? connectedPrinter;
// //   // StreamSubscription<List<Printer>>? _devicesStreamSubscription;

// //   @override
// //   void initState() {
// //     super.initState();
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       // _startScanAndAutoConnect();
// //     });
// //   }

// //   Future<String?> selectPaymentMode(BuildContext context) async {
// //     return showDialog<String>(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (context) {
// //         return AlertDialog(
// //           title: Text("Select Payment Mode", style: TextStyle(fontSize: 60.sp)),
// //           content: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               OutlinedButton(
// //                 style: OutlinedButton.styleFrom(
// //                   foregroundColor: const Color(0xFFE65C00),
// //                   side: const BorderSide(color: Color(0xFFE65C00), width: 1.5),
// //                   minimumSize: const Size(double.infinity, 55),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                 ),
// //                 onPressed: () => Navigator.pop(context, "CARD"),
// //                 child: Text("Card", style: TextStyle(fontSize: 56.sp)),
// //               ),
// //               20.verticalSpace,

// //               OutlinedButton(
// //                 style: OutlinedButton.styleFrom(
// //                   foregroundColor: const Color(0xFFE65C00),
// //                   side: const BorderSide(color: Color(0xFFE65C00), width: 1.5),
// //                   minimumSize: const Size(double.infinity, 55),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                 ),
// //                 onPressed: () => Navigator.pop(context, "UPI"),
// //                 child: Text("UPI", style: TextStyle(fontSize: 56.sp)),
// //               ),
// //               30.verticalSpace,
// //               TextButton(
// //                 style: TextButton.styleFrom(
// //                   foregroundColor: Colors.grey,
// //                   minimumSize: const Size(double.infinity, 55),
// //                   side: const BorderSide(color: Colors.grey, width: 1.5),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                 ),
// //                 onPressed: () {
// //                   isEnabled.value = false;
// //                   Navigator.pop(context, null);
// //                 },
// //                 child: Text("Cancel", style: TextStyle(fontSize: 58.sp)),
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   // Future<String> checkStatus(String urn, String tid) async {
// //   //   final body = {"urn": urn, "tid": tid};
// //   //   print("Original Request: $body");
// //   //   final encryptedData = WorldlineEncryption.encryptRequest(body);

// //   //   final response = await http.post(
// //   //     Uri.parse('https://bouat.mrlpay.com/pcpos4/StatusCheck.php?source=629'),
// //   //     headers: {'Content-Type': 'application/json'},
// //   //     body: encryptedData,
// //   //   );
// //   //   final jsonResponse = jsonDecode(response.body);
// //   //   final encrypted = jsonResponse['data'];
// //   //   final decrypt = WorldlineEncryption.decryptResponse(encrypted);

// //   //   final data = jsonDecode(decrypt);
// //   //   return data['status'];
// //   // }


// //     Future<String> checkStatus(String urn, String tid) async {
// //     final body = {"urn": urn, "tid": tid};
// //     print("Original Request: $body");
// //     final encryptedData = WorldlineEncryption.encryptRequest(body);

// //     final response = await http.post(
// //       Uri.parse('https://lb.mrlpay.com/pcpos4/StatusCheck.php?source=941'),
// //       headers: {'Content-Type': 'application/json'},
// //       body: encryptedData,
// //     );
// //     final jsonResponse = jsonDecode(response.body);
// //     final encrypted = jsonResponse['data'];
// //     final decrypt = WorldlineEncryption.decryptResponse(encrypted);

// //     final data = jsonDecode(decrypt);
// //     return data['status'];
// //   }

// //   Future<String> waitForPaymentStatus(String urn, String tid) async {
// //     while (true) {
// //       final status = await checkStatus(urn, tid);

// //       print("Status: $status");

// //       if (status == "success") {
// //         return "success";
// //       }

// //       if (status == "Failed") {
// //         return "failed";
// //       }

// //       await Future.delayed(const Duration(seconds: 5));
// //     }
// //   }



// //   // saleTransaction(String? amt, String? mode) async {
// //   //   final request = {
// //   //     "tid": "2462204U",
// //   //     "amount": amt,
// //   //     "organization_code": "Retail",
// //   //     "invoiceNumber": "",
// //   //     "rrn": "",
// //   //     "type": mode == "CARD" ? "SALE" : "SALE-UPI",
// //   //     "cb_amt": "",
// //   //     "app_code": "",
// //   //     "tokenisedValue": "",
// //   //     "actionId": mode == "CARD" ? "1" : "133",
// //   //     "request_urn": "",
// //   //   };
// //   //   print("Original Request: $request");

// //   //   final encryptedData = WorldlineEncryption.encryptRequest(request);

// //   //   final response = await http.post(
// //   //     Uri.parse(
// //   //       'https://bouat.mrlpay.com/pcpos4/TransactionRequest.php?source=629',
// //   //     ),
// //   //     headers: {'Content-Type': 'application/json'},
// //   //     body: encryptedData,
// //   //   );

// //   //   final jsonResponse = jsonDecode(response.body);

// //   //   final encrypted = jsonResponse['data'];
// //   //   final decrypt = WorldlineEncryption.decryptResponse(encrypted);
// //   //   print("decrypt json: $decrypt");
// //   //   // if (decrypt == null || decrypt.startsWith("Error")) {
// //   //   //   print("Decryption failed: $decrypt");
// //   //   //   isEnabled.value = false;
// //   //   //   Helpers.successToast("Payment failed. Please try again.");
// //   //   //   return;
// //   //   // }
// //   //   final data = jsonDecode(decrypt);
// //   //   final String urn = data['urn'];
// //   //   final String tid = data['tid'];
// //   //   return await waitForPaymentStatus(urn, tid);
// //   // }


// //     saleTransaction(String? amt, String? mode) async {
// //     final request = {
// //       "tid": "3419965A",
// //       "amount": amt,
// //       "organization_code": "Retail",
// //       "invoiceNumber": "",
// //       "rrn": "",
// //       "type": mode == "CARD" ? "SALE" : "SALE-UPI",
// //       "cb_amt": "",
// //       "app_code": "",
// //       "tokenisedValue": "",
// //       "actionId": mode == "CARD" ? "1" : "133",
// //       "request_urn": "",
// //     };
// //     print("Original Request: $request");

// //     final encryptedData = WorldlineEncryption.encryptRequest(request);

// //     final response = await http.post(
// //       Uri.parse(
// //         'https://lb.mrlpay.com/pcpos4/TransactionRequest.php?source=941',
// //       ),
// //       headers: {'Content-Type': 'application/json'},
// //       body: encryptedData,
// //     );

// //     final jsonResponse = jsonDecode(response.body);

// //     final encrypted = jsonResponse['data'];
// //     final decrypt = WorldlineEncryption.decryptResponse(encrypted);
// //     print("decrypt json: $decrypt");
// //     final data = jsonDecode(decrypt);
// //     final String urn = data['urn'];
// //     final String tid = data['tid'];
// //     return await waitForPaymentStatus(urn, tid);
// //   }


// //   void showPaymentStatusDialog(String message, {bool isSuccess = false}) {
// //   showDialog(
// //     context: context,
// //     barrierDismissible: false,
// //     builder: (context) => AlertDialog(
// //       shape: RoundedRectangleBorder(
// //         borderRadius: BorderRadius.circular(20.r),
// //       ),
// //       content: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Icon(
// //             isSuccess ? Icons.check_circle : Icons.error_outline,
// //             color: isSuccess ? Colors.green : Colors.red,
// //             size: 60.h,
// //           ),
// //           20.verticalSpace,
// //           Text(
// //             message,
// //             textAlign: TextAlign.center,
// //             style: Fontpalette.blackinter45400,
// //           ),
// //         ],
// //       ),
// //       actions: [
// //         TextButton(
// //           onPressed: () => Navigator.pop(context),
// //           child: Text("OK", style: Fontpalette.blackinter45400),
// //         ),
// //       ],
// //     ),
// //   );
// // }



// //   // Future<void> _startScanAndAutoConnect() async {
// //   //   _devicesStreamSubscription?.cancel();
// //   //   await _flutterThermalPrinterPlugin.getPrinters(
// //   //     connectionTypes: [ConnectionType.USB],
// //   //   );
// //   //   _devicesStreamSubscription = _flutterThermalPrinterPlugin.devicesStream
// //   //       .listen((event) async {
// //   //         log('Discovered printers: ${event.map((e) => e.name).toList()}');
// //   //         final filtered =
// //   //             event.where((p) => (p.name?.isNotEmpty ?? false)).toList();
// //   //         setState(() {
// //   //           printers = filtered;
// //   //         });
// //   //         if (filtered.isNotEmpty) {
// //   //           final first = filtered.first;
// //   //           if (!(first.isConnected ?? false)) {
// //   //             await _flutterThermalPrinterPlugin.connect(first);
// //   //           }
// //   //           Helpers.successToast("Printer connected.");
// //   //           setState(() {
// //   //             connectedPrinter = first;
// //   //           });
// //   //         }
// //   //       });
// //   // }

// //   // void _stopScan() {
// //   //   _flutterThermalPrinterPlugin.stopScan();
// //   //   _devicesStreamSubscription?.cancel();
// //   // }

// //   // @override
// //   // void dispose() {
// //   //   _stopScan();
// //   //   super.dispose();
// //   // }

// //   Widget receiptWidgets({
// //     String? name,
// //     String? add1,
// //     String? add2,
// //     String? billno,
// //     String? date,
// //     List<PoojaDetails>? pooja,
// //     String? mode,
// //     String? total,
// //   }) {
// //     return ConstrainedBox(
// //       constraints: const BoxConstraints(maxWidth: 380),
// //       child: Material(
// //         child: Padding(
// //           padding: const EdgeInsets.all(16.0),
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Center(
// //                 child: Text(
// //                   name ?? "NA",
// //                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //                 ),
// //               ),
// //               Center(
// //                 child: Text(
// //                   add1 ?? "NA",
// //                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
// //                 ),
// //               ),
// //               Center(
// //                 child: Text(
// //                   add2 ?? "NA",
// //                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
// //                 ),
// //               ),
// //               const Divider(thickness: 2),
// //               const SizedBox(height: 10),
// //               Text(
// //                 'Bill No: ${billno ?? "NA"}',
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               Text(
// //                 'Bill Date: ${date ?? "NA"}',
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               ),
// //               const Divider(),
// //               if (pooja == null || pooja.isEmpty)
// //                 SizedBox()
// //               else
// //                 Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     for (var i = 0; i < pooja.length; i++) ...[
// //                       Text(
// //                         '${i + 1}. ${pooja[i].name ?? "NA"}',
// //                         style: const TextStyle(fontSize: 16),
// //                       ),
// //                       Text(
// //                         '${pooja[i].diety ?? "NA"}',
// //                         style: const TextStyle(fontSize: 16),
// //                       ),
// //                       Text(
// //                         '${pooja[i].pooja ?? ""} - ₹ ${pooja[i].rate ?? "NA"}x${pooja[i].qty ?? "NA"}',
// //                         style: const TextStyle(fontSize: 16),
// //                       ),
// //                       const Divider(),
// //                     ],
// //                   ],
// //                 ),
// //               const Divider(thickness: 2),
// //               _buildReceiptRows(
// //                 'Mode: ${mode ?? "NA"}',
// //                 'Total: ₹ ${total ?? "NA"}',
// //                 isBold: true,
// //               ),
// //               const SizedBox(height: 50),
// //               const Center(
// //                 child: Text(
// //                   'Thank you!',
// //                   style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildReceiptRows(
// //     String leftText,
// //     String rightText, {
// //     bool isBold = false,
// //   }) {
// //     final style = TextStyle(
// //       fontSize: 16,
// //       fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
// //     );
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4.0),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             flex: 3,
// //             child: Text(
// //               leftText,
// //               overflow: TextOverflow.ellipsis,
// //               style: style,
// //             ),
// //           ),
// //           Expanded(
// //             flex: 1,
// //             child: Text(
// //               rightText,
// //               textAlign: TextAlign.right,
// //               overflow: TextOverflow.ellipsis,
// //               style: style,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Future<void> _printReceipts({
// //     String? name,
// //     String? add1,
// //     String? add2,
// //     String? billno,
// //     String? date,
// //     String? mode,
// //     String? total,
// //     List<PoojaDetails>? pooja,
// //   }) async {
// //     // if (connectedPrinter == null) return;
// //     try {
// //       // await _flutterThermalPrinterPlugin.printWidget(
// //       //   context,
// //       //   printer: connectedPrinter!,
// //       //   printOnBle: false, // USB only
// //       //   widget: Directionality(
// //       //     textDirection: TextDirection.ltr,
// //       //     child: Column(
// //       //       mainAxisSize: MainAxisSize.min,
// //       //       crossAxisAlignment: CrossAxisAlignment.start,
// //       //       children: [
// //       //         Center(
// //       //           child: Text(
// //       //             name ?? "",
// //       //             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// //       //           ),
// //       //         ),
// //       //         Center(child: Text(add1 ?? '')),
// //       //         Center(child: Text(add2 ?? "")),
// //       //         SizedBox(height: 10),
// //       //         Divider(thickness: 1),
// //       //         Text("Bill No: $billno"),
// //       //         Text("Date: $date"),
// //       //         Divider(thickness: 1),
// //       //         Text("1. Ganapathi Pooja - ₹100 x 1"),
// //       //         Text(
// //       //           "Mode: $mode",
// //       //           style: TextStyle(fontWeight: FontWeight.bold),
// //       //         ),
// //       //         Text(
// //       //           "Total: ₹$total",
// //       //           style: TextStyle(fontWeight: FontWeight.bold),
// //       //         ),
// //       //         SizedBox(height: 20),
// //       //         Center(
// //       //           child: Text(
// //       //             "Thank you!",
// //       //             style: TextStyle(fontStyle: FontStyle.italic),
// //       //           ),
// //       //         ),
// //       //       ],
// //       //     ),
// //       //   ),
// //       // );

// //       final bytes = generateEscPosCommands(
// //         add1: add1,
// //         add2: add2,
// //         billno: billno,
// //         date: date,
// //         mode: mode,
// //         name: name,
// //         pooja: pooja,
// //         total: total,
// //       );

// //       // await FlutterThermalPrinter.instance.printData(connectedPrinter!, bytes);
// //     } catch (e, st) {
// //       Helpers.successToast("Error while printing: $e");
// //       debugPrintStack(stackTrace: st);
// //     }
// //   }

// //   List<int> generateEscPosCommands({
// //     String? name,
// //     String? add1,
// //     String? add2,
// //     String? billno,
// //     String? date,
// //     String? mode,
// //     String? total,
// //     List<PoojaDetails>? pooja,
// //   }) {
// //     List<int> bytes = [];

// //     // Initialize
// //     bytes += [27, 64]; // ESC @

// //     // Center align
// //     bytes += [27, 97, 1]; // ESC a 1
// //     bytes += [29, 33, 0]; // GS ! 0
// //     //bold
// //     bytes += [27, 69, 1]; // ESC E 1

// //     bytes += utf8.encode("$name\n");

// //     bytes += utf8.encode("$add1\n");
// //     bytes += utf8.encode("$add2\n\n");
// //     bytes += [27, 69, 0]; //bold off
// //     // Left align
// //     bytes += [27, 97, 0]; // ESC a 0

// //     bytes += utf8.encode("Bill No: $billno\n");
// //     bytes += utf8.encode("Date: $date\n\n");

// //     for (int i = 0; i < pooja!.length; i++) {
// //       final item = pooja[i];
// //       final name = item.name;
// //       final price = item.rate;
// //       final qty = item.qty;
// // 
// //       final poojaname = item.pooja;
// //       final diety = item.diety;

// //       bytes += utf8.encode("${i + 1}. $name\n");
// //       bytes += utf8.encode("   $diety\n");
// //       bytes += utf8.encode("   $poojaname - Rs $price x$qty\n");
// //     }

// //     bytes += [27, 97, 2]; // ESC a 2 → Right align
// //     bytes += [27, 69, 1]; // ESC E n (bold on)
// //     bytes += utf8.encode("\nTotal: Rs $total\n");
// //     bytes += utf8.encode("Mode: $mode\n");
// //     bytes += [27, 69, 0]; // ESC E n (bold off)
// //     bytes += [27, 97, 1]; // ESC a 1 align centre
// //     bytes += utf8.encode("\nThank you!\n\n\n");

// //     // Cut (if supported)
// //     bytes += [29, 86, 66, 0]; // GS V B n

// //     return bytes;
// //   }

// //   // paymentrazorpay({String? amt}) {
// //   //   Razorpay razorpay = Razorpay();
// //   //   var options = {
// //   //     'key': 'rzp_live_NGgmtciA7z56d4',
// //   //     'amount': "${amt}00" ?? 0,
// //   //     'name': 'SREE KADAMPUZHA.',
// //   //     'description': 'Pooja Booking',
// //   //     'retry': {'enabled': true, 'max_count': 1},
// //   //     'send_sms_hash': true,
// //   //     'prefill': {'contact': '8888888888', 'email': 'test@razorpay.com'},
// //   //     'external': {
// //   //       'wallets': ['paytm'],
// //   //     },
// //   //   };
// //   //   razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentErrorResponse);
// //   //   razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccessResponse);
// //   //   razorpay.open(options);
// //   // }

// //   // void handlePaymentErrorResponse(PaymentFailureResponse response) {
// //   //   print(response.message);
// //   //   isEnabled.value = false;
// //   //   Helpers.successToast("Payment failed");
// //   // }

// //   // void handlePaymentSuccessResponse(PaymentSuccessResponse response) async {
// //   //   final home = context.read<HomeProvider>();

// //   //   ;
// //   //   await home.saveBill(
// //   //     transid: response.paymentId,
// //   //     onSuccess: () {
// //   //       Helpers.successToast(home.saveBillResponse?.message ?? 'Bill Saved');
// //   //       Navigator.pushAndRemoveUntil(
// //   //         context,
// //   //         MaterialPageRoute(builder: (context) => const MyHomePage()),
// //   //         (route) => false,
// //   //       );
// //   //       isEnabled.value = false;
// //   //     },
// //   //     onFailure: () {
// //   //       isEnabled.value = false;
// //   //     },
// //   //   );
// //   // }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Consumer<HomeProvider>(
// //         builder:
// //             (context, home, child) => Container(
// //               decoration: BoxDecoration(
// //                 gradient: LinearGradient(
// //                   begin: AlignmentDirectional.topCenter,
// //                   end: AlignmentDirectional.bottomCenter,
// //                   colors: [
// //                     const Color.fromARGB(255, 243, 233, 98),
// //                     const Color.fromARGB(255, 244, 245, 199),
// //                     Colors.white,
// //                     Colors.white,
// //                     Colors.white,
// //                   ],
// //                 ),
// //               ),
// //               child: Stack(
// //                 children: [
// //                   Positioned(
// //                     top: -30.h,
// //                     right: -150.w,
// //                     child: Container(
// //                       height: 220.h,
// //                       width: 702.w,
// //                       decoration: BoxDecoration(
// //                         image: DecorationImage(
// //                           fit: BoxFit.fill,
// //                           image: AssetImage("assets/images/flwr.png"),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                   Positioned(
// //                     top: -45.h,
// //                     left: -250.w,
// //                     child: Container(
// //                       height: 220.h,
// //                       width: 702.w,
// //                       decoration: BoxDecoration(
// //                         image: DecorationImage(
// //                           fit: BoxFit.fill,
// //                           image: AssetImage("assets/images/flwr.png"),
// //                         ),
// //                       ),
// //                     ),
// //                   ),

// //                   Column(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       Expanded(
// //                         child: Column(
// //                           children: [
// //                             25.verticalSpace,
// //                             Container(
// //                               decoration: BoxDecoration(
// //                                 color: Colors.white,
// //                                 borderRadius: BorderRadius.circular(45.r),
// //                               ),
// //                               child: Row(
// //                                 mainAxisAlignment:
// //                                     MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   Column(
// //                                     crossAxisAlignment:
// //                                         CrossAxisAlignment.start,
// //                                     children: [
// //                                       Text(
// //                                         "Sree Kadampuzha Bhagavathy Temple",
// //                                         style: Fontpalette.brown65700,
// //                                       ),
// //                                       Text(
// //                                         "Melmuri, Kadampuzha, Kerala",
// //                                         style: Fontpalette.brown45600,
// //                                       ),
// //                                     ],
// //                                   ),
// //                                   Container(
// //                                     height: 80.h,
// //                                     width: 200.w,
// //                                     decoration: BoxDecoration(
// //                                       image: DecorationImage(
// //                                         fit: BoxFit.contain,
// //                                         image: AssetImage(
// //                                           "assets/images/poojabookingimg.png",
// //                                         ),
// //                                       ),
// //                                     ),
// //                                   ),
// //                                 ],
// //                               ).horizontalPadding(60.w).verticalPadding(15.h),
// //                             ),
// //                             20.verticalSpace,
// //                             Expanded(
// //                               child: Container(
// //                                 decoration: BoxDecoration(
// //                                   borderRadius: BorderRadius.circular(45.r),
// //                                   color: Colors.white,
// //                                 ),
// //                                 child: Column(
// //                                   children: [
// //                                     Row(
// //                                       mainAxisAlignment:
// //                                           MainAxisAlignment.spaceBetween,
// //                                       children: [
// //                                         IconButton(
// //                                           onPressed:
// //                                               () => Navigator.of(context).pop(),
// //                                           icon: Icon(
// //                                             Icons.arrow_back_rounded,
// //                                             size: 80.w,
// //                                           ),
// //                                         ),
// //                                         Text(
// //                                           "Bill details",
// //                                           style: Fontpalette.blackinter50400,
// //                                         ),
// //                                         IconButton(
// //                                           onPressed:
// //                                               () => Navigator.of(context).pop(),
// //                                           icon: Icon(
// //                                             color: Colors.white,
// //                                             Icons.arrow_back_rounded,
// //                                             size: 70.w,
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                     10.verticalSpace,
// //                                     Container(
// //                                       height: 2.h,
// //                                       width: double.infinity,
// //                                       color: HexColor("#D97000"),
// //                                     ),
// //                                     20.verticalSpace,
// //                                     Expanded(
// //                                       child: ListView.separated(
// //                                         separatorBuilder:
// //                                             (context, index) =>
// //                                                 10.verticalSpace,
// //                                         itemCount:
// //                                             home
// //                                                 .previewBillResponse
// //                                                 ?.data
// //                                                 ?.poojaDetails
// //                                                 ?.length ??
// //                                             0,
// //                                         // shrinkWrap: true,
// //                                         itemBuilder: (context, index) {
// //                                           final item =
// //                                               home
// //                                                   .previewBillResponse
// //                                                   ?.data
// //                                                   ?.poojaDetails![index];
// //                                           // The preview API doesn't receive/echo the pooja
// //                                           // name in the selected language (only IDs), so
// //                                           // fall back to the locally-tracked, already
// //                                           // localized name for display.
// //                                           final localPoojaName =
// //                                               index < home.pooja.length
// //                                                   ? home.pooja[index].pooja
// //                                                   : null;
// //                                           // "Kiosk User" is just a placeholder sent to
// //                                           // satisfy the API for Muttarukkal/Coconut/Net
// //                                           // Bag entries — not a real name, so don't show it.
// //                                           final rawDisplayName =
// //                                               (index < home.pooja.length
// //                                                   ? home.pooja[index].name
// //                                                   : null) ??
// //                                               item?.name;
// //                                           final displayName =
// //                                               rawDisplayName == "Kiosk User"
// //                                                   ? ""
// //                                                   : rawDisplayName;
// //                                           return Container(
// //                                             decoration: BoxDecoration(
// //                                               borderRadius:
// //                                                   BorderRadius.circular(16.r),
// //                                               border: Border.all(
// //                                                 color: HexColor("#AD9999"),
// //                                               ),
// //                                             ),
// //                                             child: Column(
// //                                               crossAxisAlignment:
// //                                                   CrossAxisAlignment.start,
// //                                               children: [
// //                                                 Row(
// //                                                   children: [
// //                                                     Expanded(
// //                                                       child: Text(
// //                                                         "$displayName",
// //                                                         style:
// //                                                             Fontpalette
// //                                                                 .black45600,
// //                                                       ),
// //                                                     ),
// //                                                     10.horizontalSpace,
// //                                                     // The Coconut line is
// //                                                     // always added together
// //                                                     // with its Muttarukkal
// //                                                     // line — it's removed
// //                                                     // automatically when the
// //                                                     // Muttarukkal line is
// //                                                     // removed, so it doesn't
// //                                                     // get its own button.
// //                                                     if (item?.poojaId ==
// //                                                         HomeProvider
// //                                                             .coconutPoojaId)
// //                                                       SizedBox()
// //                                                     else
// //                                                       InkWell(
// //                                                         onTap: () async {
// //                                                           final isMuttarukkal =
// //                                                               item?.poojaId ==
// //                                                               HomeProvider
// //                                                                   .muttarukkalPoojaId;
// //                                                           if (isMuttarukkal) {
// //                                                             await home.removeMuttarukkalGroup(
// //                                                               val: Navigator.of(
// //                                                                 context,
// //                                                               ),
// //                                                               index: index,
// //                                                             );
// //                                                           } else {
// //                                                             await home.removePooja(
// //                                                               val: Navigator.of(
// //                                                                 context,
// //                                                               ),
// //                                                               index: index,
// //                                                             );
// //                                                           }
// //                                                         },
// //                                                         child: Container(
// //                                                           decoration: BoxDecoration(
// //                                                             borderRadius:
// //                                                                 BorderRadius.circular(
// //                                                                   20.r,
// //                                                                 ),
// //                                                             color:
// //                                                                 const Color.fromARGB(
// //                                                                   255,
// //                                                                   238,
// //                                                                   102,
// //                                                                   23,
// //                                                                 ),
// //                                                           ),
// //                                                           child:
// //                                                               home.poojaremoveloader ==
// //                                                                       LoaderState
// //                                                                           .loading
// //                                                                   ? CircularProgressIndicator(
// //                                                                     color:
// //                                                                         Colors
// //                                                                             .white,
// //                                                                   ).horizontalPadding(
// //                                                                     20.w,
// //                                                                   )
// //                                                                   : Text(
// //                                                                     "Remove",
// //                                                                     style:
// //                                                                         Fontpalette
// //                                                                             .white38500,
// //                                                                   ).symmetricPadding(
// //                                                                     vertical:
// //                                                                         5.h,
// //                                                                     horizontal:
// //                                                                         20.w,
// //                                                                   ),
// //                                                         ),
// //                                                       ),
// //                                                   ],
// //                                                 ),
// //                                                 20.verticalSpace,
// //                                                 Container(
// //                                                   height: 1.h,
// //                                                   width: double.infinity,
// //                                                   color: HexColor("#C9BEBE"),
// //                                                 ),
// //                                                 Column(
// //                                                   children: [
// //                                                     Row(
// //                                                       mainAxisAlignment:
// //                                                           MainAxisAlignment
// //                                                               .spaceBetween,
// //                                                       children: [
// //                                                         item?.poojaId == null
// //                                                             ? SizedBox()
// //                                                             : Row(
// //                                                               children: [
// //                                                                 SizedBox(
// //                                                                   width: 600.w,
// //                                                                   child: Text(
// //                                                                     "${localPoojaName ?? item?.pooja}",
// //                                                                     style:
// //                                                                         Fontpalette
// //                                                                             .black45600,
// //                                                                   ),
// //                                                                 ),
// //                                                                 Text(
// //                                                                   "x ${item?.qty}",
// //                                                                   style:
// //                                                                       Fontpalette
// //                                                                           .black45600,
// //                                                                 ),
// //                                                               ],
// //                                                             ),

// //                                                         Text(
// //                                                           "₹ ${item?.rate}",
// //                                                           style:
// //                                                               Fontpalette
// //                                                                   .black45600,
// //                                                         ),
// //                                                       ],
// //                                                     ).verticalPadding(7.h),
// //                                                   ],
// //                                                 ),
// //                                               ],
// //                                             ).symmetricPadding(
// //                                               vertical: 15.h,
// //                                               horizontal: 60.w,
// //                                             ),
// //                                           );
// //                                         },
// //                                       ),
// //                                     ),
// //                                   ],
// //                                 ).horizontalPadding(60.w).verticalPadding(20.h),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                       Column(
// //                         children: [
// //                           Row(
// //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                             children: [
// //                               Column(
// //                                 crossAxisAlignment: CrossAxisAlignment.start,
// //                                 children: [
// //                                   Text(
// //                                     "Total Amount",
// //                                     style: Fontpalette.blackinter50400,
// //                                   ),
// //                                   Text(
// //                                     "₹ ${home.grossamount?.toStringAsFixed(0)}",
// //                                     style: Fontpalette.black60700,
// //                                   ),
// //                                 ],
// //                               ),
// //                               // IconButton(
// //                               //   onPressed:
// //                               //       connectedPrinter != null
// //                               //           ? _printReceipts
// //                               //           : null,

// //                               //   icon: Icon(Icons.price_change),
// //                               // ),
// //                               ValueListenableBuilder<bool>(
// //                                 valueListenable: isEnabled,
// //                                 builder:
// //                                     (context, value, child) => InkWell(
// //                                       //---------------------------------------------------------------------------------------
// //                                       onTap: () async {
// //                                         isEnabled.value = true;
// //                                         String? selectedPaymentMode =
// //                                             await selectPaymentMode(context);
// //                                         print(
// //                                           "Selected Payment Mode: $selectedPaymentMode",
// //                                         );
// //                                         if (selectedPaymentMode == null) {
// //                                           isEnabled.value = false;
// //                                           return;
// //                                         }
// //                                         showWaitingDialog();
// //                                         final paymentStatus =
// //                                             await saleTransaction(
// //                                               home.grossamount?.toStringAsFixed(
// //                                                 2,
// //                                               ),
// //                                               selectedPaymentMode,
// //                                             );
// //                                         Navigator.pop(context); // Dismiss the waiting dialog

// //                                         bool connected =
// //                                             await PrinterService.connect();
// //                                         print(
// //                                           "Payment Status..button: $paymentStatus",
// //                                         );
// //                                         // if (paymentStatus == "success") {
// //                                         // AFTER
// //                                           if (paymentStatus == "timeout") {
// //                                             isEnabled.value = false;
// //                                             Helpers.successToast(
// //                                               "Payment timed out. Please try again.",
// //                                             );
// //                                             return;
// //                                           }
// //                                           if (paymentStatus == "success") {
// //                                           await home.saveBill(
// //                                             transid: "test",
// //                                             paymentMode:
// //                                                 selectedPaymentMode == "CARD"
// //                                                     ? 4
// //                                                     : 6,
// //                                             onSuccess: () async {
// //                                               Helpers.successToast(
// //                                                 home
// //                                                         .saveBillResponse
// //                                                         ?.message ??
// //                                                     'Bill Saved',
// //                                               );
// //                                               DateTime parsedDate =
// //                                                   DateTime.parse(
// //                                                     home
// //                                                             .saveBillResponse
// //                                                             ?.summary
// //                                                             ?.billDate ??
// //                                                         '',
// //                                                   );

// //                                               // Format it to desired format: dd-MM-yyyy HH:mm:ss
// //                                               String formatted = DateFormat(
// //                                                 'dd-MM-yyyy HH:mm:ss',
// //                                               ).format(parsedDate);
// //                                               if (connected) {
// //                                                 final templeData =
// //                                                     home
// //                                                         .saveBillResponse
// //                                                         ?.temple;
// //                                                 // Malayalam selected (lanid != 1) and a
// //                                                 // translated name is available — otherwise
// //                                                 // fall back to the English name.
// //                                                 final templeName =
// //                                                     widget.lanid != 1 &&
// //                                                             (templeData
// //                                                                     ?.nameMal
// //                                                                     ?.isNotEmpty ??
// //                                                                 false)
// //                                                         ? templeData!.nameMal
// //                                                         : templeData?.name;
// //                                                 await PrinterService.printReceipt(
// //                                                   temple: templeName,
// //                                                   templeAddress:
// //                                                       home
// //                                                           .saveBillResponse
// //                                                           ?.temple
// //                                                           ?.addressLine1 ??
// //                                                       '',
// //                                                   templePlace:
// //                                                       home
// //                                                           .saveBillResponse
// //                                                           ?.temple
// //                                                           ?.addressLine2 ??
// //                                                       '',
// //                                                   today: formatted,
// //                                                   id:
// //                                                       home
// //                                                           .saveBillResponse
// //                                                           ?.summary
// //                                                           ?.id,
// //                                                   mode:
// //                                                       home
// //                                                           .saveBillResponse
// //                                                           ?.summary
// //                                                           ?.mode
// //                                                           .toString(),
// //                                                   total:
// //                                                       home
// //                                                           .saveBillResponse
// //                                                           ?.summary
// //                                                           ?.total
// //                                                           .toString(),
// //                                                   website:
// //                                                       home
// //                                                           .saveBillResponse
// //                                                           ?.temple
// //                                                           ?.website ??
// //                                                       '',
// //                                                   items:
// //                                                       home
// //                                                           .pooja
// //                                                           .asMap()
// //                                                           .entries
// //                                                           .map(
// //                                                             (entry) => {
// //                                                               "personId":
// //                                                                   entry.key +
// //                                                                   1, // index
// //                                                               "personName":
// //                                                                   entry
// //                                                                       .value
// //                                                                       .name,
// //                                                               "deity":
// //                                                                   entry
// //                                                                       .value
// //                                                                       .diety,
// //                                                               "star":
// //                                                                   entry
// //                                                                       .value
// //                                                                       .star,
// //                                                               "pooja":
// //                                                                   entry
// //                                                                       .value
// //                                                                       .pooja,
// //                                                               "qty":
// //                                                                   entry
// //                                                                       .value
// //                                                                       .qty,
// //                                                               "rate":
// //                                                                   entry
// //                                                                       .value
// //                                                                       .rate,
// //                                                               "date":
// //                                                                   entry
// //                                                                       .value
// //                                                                       .date,
// //                                                               "address":
// //                                                                   entry
// //                                                                       .value
// //                                                                       .address,
// //                                                             },
// //                                                           )
// //                                                           .toList(),
// //                                                 );
// //                                                 isEnabled.value = false;
// //                                                 Navigator.pushAndRemoveUntil(
// //                                                   context,
// //                                                   MaterialPageRoute(
// //                                                     builder:
// //                                                         (context) =>
// //                                                             MyHomePage(),
// //                                                   ),
// //                                                   (route) => false,
// //                                                 );
// //                                               } else {
// //                                                 Helpers.successToast(
// //                                                   "Failed to connect to printer. Bill saved but printing failed.",
// //                                                 );
// //                                                 isEnabled.value = false;
// //                                                 Navigator.pushAndRemoveUntil(
// //                                                   context,
// //                                                   MaterialPageRoute(
// //                                                     builder:
// //                                                         (context) =>
// //                                                             MyHomePage(),
// //                                                   ),
// //                                                   (route) => false,
// //                                                 );
// //                                               }
// //                                             },
// //                                             onFailure: () async {
// //                                               isEnabled.value = false;
// //                                             },
// //                                           );
// //                                         } else {
// //                                           isEnabled.value = false;
// //                                           showPaymentStatusDialog(
// //                                             "Payment failed",
// //                                           );
// //                                         }
// //                                       },

// // //----------------------------------------------------------------------------------------------------------------------------------

// // // onTap: () async {
// // //   isEnabled.value = true;

// // //   String? selectedPaymentMode;
// // //   String paymentStatus;
// // //   bool connected = false;

// // //   if (kSkipPaymentAndPrint) {
// // //     // TEST MODE: no payment, no printer
// // //     selectedPaymentMode = "CARD";
// // //     paymentStatus = "success";
// // //   } else {
// // //     selectedPaymentMode = await selectPaymentMode(context);
// // //     print("Selected Payment Mode: $selectedPaymentMode");
// // //     if (selectedPaymentMode == null) {
// // //       isEnabled.value = false;
// // //       return;
// // //     }
// // //     showWaitingDialog();
// // //     paymentStatus = await saleTransaction(
// // //       home.grossamount?.toStringAsFixed(2),
// // //       selectedPaymentMode,
// // //     );
// // //     Navigator.pop(context); // dismiss waiting dialog
// // //     connected = await PrinterService.connect();
// // //   }

// // //   print("Payment Status..button: $paymentStatus");

// // //   if (paymentStatus == "timeout") {
// // //     isEnabled.value = false;
// // //     Helpers.successToast("Payment timed out. Please try again.");
// // //     return;
// // //   }

// // //   if (paymentStatus == "success") {
// // //     await home.saveBill(
// // //       transid: "test",
// // //       paymentMode: selectedPaymentMode == "CARD" ? 4 : 6,
// // //       onSuccess: () async {
// // //         Helpers.successToast(
// // //           home.saveBillResponse?.message ?? 'Bill Saved',
// // //         );

// // //         if (!kSkipPaymentAndPrint && connected) {
// // //           final parsedDate = DateTime.parse(
// // //             home.saveBillResponse?.summary?.billDate ?? '',
// // //           );
// // //           final formatted =
// // //               DateFormat('dd-MM-yyyy HH:mm:ss').format(parsedDate);
// // //           final templeData = home.saveBillResponse?.temple;
// // //           final templeName = widget.lanid != 1 &&
// // //                   (templeData?.nameMal?.isNotEmpty ?? false)
// // //               ? templeData!.nameMal
// // //               : templeData?.name;

// // //           await PrinterService.printReceipt(
// // //             temple: templeName,
// // //             templeAddress: templeData?.addressLine1 ?? '',
// // //             templePlace: templeData?.addressLine2 ?? '',
// // //             today: formatted,
// // //             id: home.saveBillResponse?.summary?.id,
// // //             mode: home.saveBillResponse?.summary?.mode.toString(),
// // //             total: home.saveBillResponse?.summary?.total.toString(),
// // //             website: templeData?.website ?? '',
// // //             items: home.pooja
// // //                 .asMap()
// // //                 .entries
// // //                 .map((entry) => {
// // //                       "personId": entry.key + 1,
// // //                       "personName": entry.value.name,
// // //                       "deity": entry.value.diety,
// // //                       "star": entry.value.star,
// // //                       "pooja": entry.value.pooja,
// // //                       "qty": entry.value.qty,
// // //                       "rate": entry.value.rate,
// // //                       "date": entry.value.date,
// // //                       "address": entry.value.address,
// // //                     })
// // //                 .toList(),
// // //           );
// // //         } else if (!kSkipPaymentAndPrint) {
// // //           Helpers.successToast(
// // //             "Failed to connect to printer. Bill saved but printing failed.",
// // //           );
// // //         }

// // //         isEnabled.value = false;
// // //         Navigator.pushAndRemoveUntil(
// // //           context,
// // //           MaterialPageRoute(builder: (context) => MyHomePage()),
// // //           (route) => false,
// // //         );
// // //       },
// // //       onFailure: () async {
// // //         isEnabled.value = false;
// // //       },
// // //     );
// // //   } else {
// // //     isEnabled.value = false;
// // //     showPaymentStatusDialog("Payment failed");
// // //   }
// // // },
// //                                       child: Container(
// //                                         decoration: BoxDecoration(
// //                                           borderRadius: BorderRadius.circular(
// //                                             27.r,
// //                                           ),
// //                                           color: HexColor("#EC5002"),
// //                                         ),
// //                                         child:
// //                                             // isEnabled.value == true
// //                                             //     ? CircularProgressIndicator(
// //                                             //       color: Colors.white,
// //                                             //     ).horizontalPadding(20.w)
// //                                             //     : Text(
// //                                             //       "Confirm",
// //                                             //       style: Fontpalette.white45600,
// //                                             //     ).symmetricPadding(
// //                                             //       vertical: 18.h,
// //                                             //       horizontal: 150.w,
// //                                             //     ),
// //                                             // AFTER
// //                                             isEnabled.value == true
// //                                                 ? CircularProgressIndicator(
// //                                                     color: Colors.white,
// //                                                   ).horizontalPadding(20.w)
// //                                                 : Text(
// //                                                     "Continue",
// //                                                     style: Fontpalette.white50700,
// //                                                   ).symmetricPadding(
// //                                                     vertical: 18.h,
// //                                                     horizontal: 150.w,
// //                                                   ),
// //                                       ),
// //                                     ),
// //                               ),
// //                             ],
// //                           ),
// //                           20.verticalSpace,
// //                         ],
// //                       ).horizontalPadding(100.w),
// //                     ],
// //                   ).horizontalPadding(90.w).topPadding(40.h).bottomPadding(5.h),
// //                 ],
// //               ),
// //             ),
// //       ),
// //     );
// //   }


// //   void showWaitingDialog() {
// //   showDialog(
// //     context: context,
// //     barrierDismissible: false,
// //     builder: (context) => AlertDialog(
// //       shape: RoundedRectangleBorder(
// //         borderRadius: BorderRadius.circular(20.r),
// //       ),
// //       content: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           CircularProgressIndicator(color: HexColor("#EC5002")),
// //           20.verticalSpace,
// //           Text(
// //             "Waiting for payment...",
// //             textAlign: TextAlign.center,
// //             style: Fontpalette.blackinter45400,
// //           ),
// //         ],
// //       ),
// //     ),
// //   );
// // }
// // }





// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:http/http.dart' as http;
// import 'package:intl/intl.dart' show DateFormat;
// import 'package:kiosk/color_pallatte.dart';
// import 'package:kiosk/extension.dart';
// import 'package:kiosk/fontpallate.dart';
// import 'package:kiosk/models/save_bill_body.dart';
// import 'package:kiosk/print_service.dart';
// import 'package:kiosk/provider/homeprovider.dart';
// import 'package:kiosk/services/helpers.dart';
// import 'package:kiosk/services/provider_helper_class.dart';
// import 'package:kiosk/view/encrypt.dart';
// import 'package:kiosk/view/homepage.dart';
// import 'package:provider/provider.dart';

// class PreviewScreen extends StatefulWidget {
//   const PreviewScreen({super.key, this.lanid});
//   final int? lanid;
//   @override
//   State<PreviewScreen> createState() => _PreviewScreenState();
// }

// class _PreviewScreenState extends State<PreviewScreen> {
//   final ValueNotifier<bool> isEnabled = ValueNotifier<bool>(false);

//   // Placeholder names sent to the API (not real customer names) - never shown.
//   static const List<String> _placeholderNames = ["Kiosk User", "BEVCO"];

//   @override
//   void initState() {
//     super.initState();
//   }

//   Future<String?> selectPaymentMode(BuildContext context) async {
//     return showDialog<String>(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Select Payment Mode", style: TextStyle(fontSize: 60.sp)),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: const Color(0xFFE65C00),
//                   side: const BorderSide(color: Color(0xFFE65C00), width: 1.5),
//                   minimumSize: const Size(double.infinity, 55),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () => Navigator.pop(context, "CARD"),
//                 child: Text("Card", style: TextStyle(fontSize: 56.sp)),
//               ),
//               20.verticalSpace,
//               OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: const Color(0xFFE65C00),
//                   side: const BorderSide(color: Color(0xFFE65C00), width: 1.5),
//                   minimumSize: const Size(double.infinity, 55),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () => Navigator.pop(context, "UPI"),
//                 child: Text("UPI", style: TextStyle(fontSize: 56.sp)),
//               ),
//               30.verticalSpace,
//               TextButton(
//                 style: TextButton.styleFrom(
//                   foregroundColor: Colors.grey,
//                   minimumSize: const Size(double.infinity, 55),
//                   side: const BorderSide(color: Colors.grey, width: 1.5),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () {
//                   isEnabled.value = false;
//                   Navigator.pop(context, null);
//                 },
//                 child: Text("Cancel", style: TextStyle(fontSize: 58.sp)),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Future<String> checkStatus(String urn, String tid) async {
//     final body = {"urn": urn, "tid": tid};
//     print("Original Request: $body");
//     final encryptedData = WorldlineEncryption.encryptRequest(body);

//     final response = await http.post(
//       Uri.parse('https://lb.mrlpay.com/pcpos4/StatusCheck.php?source=941'),
//       headers: {'Content-Type': 'application/json'},
//       body: encryptedData,
//     );
//     final jsonResponse = jsonDecode(response.body);
//     final encrypted = jsonResponse['data'];
//     final decrypt = WorldlineEncryption.decryptResponse(encrypted);

//     final data = jsonDecode(decrypt);
//     return data['status'];
//   }

//   Future<String> waitForPaymentStatus(String urn, String tid) async {
//     while (true) {
//       final status = await checkStatus(urn, tid);

//       print("Status: $status");

//       if (status == "success") {
//         return "success";
//       }

//       if (status == "Failed") {
//         return "failed";
//       }

//       await Future.delayed(const Duration(seconds: 5));
//     }
//   }

//   saleTransaction(String? amt, String? mode) async {
//     final request = {
//       "tid": "3419965A",
//       "amount": amt,
//       "organization_code": "Retail",
//       "invoiceNumber": "",
//       "rrn": "",
//       "type": mode == "CARD" ? "SALE" : "SALE-UPI",
//       "cb_amt": "",
//       "app_code": "",
//       "tokenisedValue": "",
//       "actionId": mode == "CARD" ? "1" : "133",
//       "request_urn": "",
//     };
//     print("Original Request: $request");

//     final encryptedData = WorldlineEncryption.encryptRequest(request);

//     final response = await http.post(
//       Uri.parse(
//         'https://lb.mrlpay.com/pcpos4/TransactionRequest.php?source=941',
//       ),
//       headers: {'Content-Type': 'application/json'},
//       body: encryptedData,
//     );

//     final jsonResponse = jsonDecode(response.body);

//     final encrypted = jsonResponse['data'];
//     final decrypt = WorldlineEncryption.decryptResponse(encrypted);
//     print("decrypt json: $decrypt");
//     final data = jsonDecode(decrypt);
//     final String urn = data['urn'];
//     final String tid = data['tid'];
//     return await waitForPaymentStatus(urn, tid);
//   }

//   void showPaymentStatusDialog(String message, {bool isSuccess = false}) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.r),
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               isSuccess ? Icons.check_circle : Icons.error_outline,
//               color: isSuccess ? Colors.green : Colors.red,
//               size: 60.h,
//             ),
//             20.verticalSpace,
//             Text(
//               message,
//               textAlign: TextAlign.center,
//               style: Fontpalette.blackinter45400,
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text("OK", style: Fontpalette.blackinter45400),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget receiptWidgets({
//     String? name,
//     String? add1,
//     String? add2,
//     String? billno,
//     String? date,
//     List<PoojaDetails>? pooja,
//     String? mode,
//     String? total,
//   }) {
//     return ConstrainedBox(
//       constraints: const BoxConstraints(maxWidth: 380),
//       child: Material(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Text(
//                   name ?? "NA",
//                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               Center(
//                 child: Text(
//                   add1 ?? "NA",
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               Center(
//                 child: Text(
//                   add2 ?? "NA",
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               const Divider(thickness: 2),
//               const SizedBox(height: 10),
//               Text(
//                 'Bill No: ${billno ?? "NA"}',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               Text(
//                 'Bill Date: ${date ?? "NA"}',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const Divider(),
//               if (pooja == null || pooja.isEmpty)
//                 SizedBox()
//               else
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     for (var i = 0; i < pooja.length; i++) ...[
//                       Text(
//                         '${i + 1}. ${pooja[i].name ?? "NA"}',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                       Text(
//                         '${pooja[i].diety ?? "NA"}',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                       Text(
//                         '${pooja[i].pooja ?? ""} - ₹ ${pooja[i].rate ?? "NA"}x${pooja[i].qty ?? "NA"}',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                       const Divider(),
//                     ],
//                   ],
//                 ),
//               const Divider(thickness: 2),
//               _buildReceiptRows(
//                 'Mode: ${mode ?? "NA"}',
//                 'Total: ₹ ${total ?? "NA"}',
//                 isBold: true,
//               ),
//               const SizedBox(height: 50),
//               const Center(
//                 child: Text(
//                   'Thank you!',
//                   style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildReceiptRows(
//     String leftText,
//     String rightText, {
//     bool isBold = false,
//   }) {
//     final style = TextStyle(
//       fontSize: 16,
//       fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//     );
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 3,
//             child: Text(
//               leftText,
//               overflow: TextOverflow.ellipsis,
//               style: style,
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Text(
//               rightText,
//               textAlign: TextAlign.right,
//               overflow: TextOverflow.ellipsis,
//               style: style,
//             ),
//           ),
//         ],
//       ),
//     );
//   }


//   Future<void> _onContinuePressed(HomeProvider home) async {
//   if (isEnabled.value) return;
//   isEnabled.value = true;

//   // 1) Save the bill first. Printing must never block this.
//   bool saved = false;
//   await home.saveBill(
//     transid: "BEVCO",
//     paymentMode: 4,
//     onSuccess: () => saved = true,
//     onFailure: () => saved = false,
//   );

//   if (!saved) {
//     // Also covers the offline case, where saveBill returns without any callback.
//     Helpers.successToast("Bill saving failed");
//     isEnabled.value = false;
//     return;
//   }

//   Helpers.successToast(home.saveBillResponse?.message ?? "Bill Saved");

//   // 2) Try to print. Any failure here is non-fatal because the bill is already saved.
//   try {
//     final connected = await PrinterService.connect();
//     if (connected) {
//       final templeData = home.saveBillResponse?.temple;
//       final templeName =
//           widget.lanid != 1 && (templeData?.nameMal?.isNotEmpty ?? false)
//               ? templeData!.nameMal
//               : templeData?.name;

//       final billDate = home.saveBillResponse?.summary?.billDate;
//       final formatted = (billDate != null && billDate.isNotEmpty)
//           ? DateFormat('dd-MM-yyyy HH:mm:ss').format(DateTime.parse(billDate))
//           : DateFormat('dd-MM-yyyy HH:mm:ss').format(DateTime.now());

//       await PrinterService.printReceipt(
//         temple: templeName,
//         templeAddress: templeData?.addressLine1 ?? '',
//         templePlace: templeData?.addressLine2 ?? '',
//         today: formatted,
//         id: home.saveBillResponse?.summary?.id,
//         mode: home.saveBillResponse?.summary?.mode?.toString(),
//         total: home.saveBillResponse?.summary?.total?.toString(),
//         website: templeData?.website ?? '',
//         items: home.pooja.map((p) => {
//               "deity": p.diety,
//               "pooja": p.pooja,
//               "qty": p.qty,
//               "rate": p.rate,
//               "date": p.date,
//               "address": p.address,
//             }).toList(),
//       );
//     } else {
//       Helpers.successToast("Bill saved, but the printer is not connected");
//     }
//   } catch (e, st) {
//     debugPrint("Print error: $e");
//     debugPrintStack(stackTrace: st);
//     Helpers.successToast("Bill saved, but printing failed");
//   }

//   isEnabled.value = false;
//   if (!mounted) return;
//   Navigator.pushAndRemoveUntil(
//     context,
//     MaterialPageRoute(builder: (context) => MyHomePage()),
//     (route) => false,
//   );
// }

//   Future<void> _printReceipts({
//     String? name,
//     String? add1,
//     String? add2,
//     String? billno,
//     String? date,
//     String? mode,
//     String? total,
//     List<PoojaDetails>? pooja,
//   }) async {
//     try {
//       final bytes = generateEscPosCommands(
//         add1: add1,
//         add2: add2,
//         billno: billno,
//         date: date,
//         mode: mode,
//         name: name,
//         pooja: pooja,
//         total: total,
//       );
//     } catch (e, st) {
//       Helpers.successToast("Error while printing: $e");
//       debugPrintStack(stackTrace: st);
//     }
//   }

//   List<int> generateEscPosCommands({
//     String? name,
//     String? add1,
//     String? add2,
//     String? billno,
//     String? date,
//     String? mode,
//     String? total,
//     List<PoojaDetails>? pooja,
//   }) {
//     List<int> bytes = [];

//     // Initialize
//     bytes += [27, 64]; // ESC @

//     // Center align
//     bytes += [27, 97, 1]; // ESC a 1
//     bytes += [29, 33, 0]; // GS ! 0
//     //bold
//     bytes += [27, 69, 1]; // ESC E 1

//     bytes += utf8.encode("$name\n");

//     bytes += utf8.encode("$add1\n");
//     bytes += utf8.encode("$add2\n\n");
//     bytes += [27, 69, 0]; //bold off
//     // Left align
//     bytes += [27, 97, 0]; // ESC a 0

//     bytes += utf8.encode("Bill No: $billno\n");
//     bytes += utf8.encode("Date: $date\n\n");

//     for (int i = 0; i < pooja!.length; i++) {
//       final item = pooja[i];
//       final name = item.name;
//       final price = item.rate;
//       final qty = item.qty;

//       final poojaname = item.pooja;
//       final diety = item.diety;

//       bytes += utf8.encode("${i + 1}. $name\n");
//       bytes += utf8.encode("   $diety\n");
//       bytes += utf8.encode("   $poojaname - Rs $price x$qty\n");
//     }

//     bytes += [27, 97, 2]; // ESC a 2 → Right align
//     bytes += [27, 69, 1]; // ESC E n (bold on)
//     bytes += utf8.encode("\nTotal: Rs $total\n");
//     bytes += utf8.encode("Mode: $mode\n");
//     bytes += [27, 69, 0]; // ESC E n (bold off)
//     bytes += [27, 97, 1]; // ESC a 1 align centre
//     bytes += utf8.encode("\nThank you!\n\n\n");

//     // Cut (if supported)
//     bytes += [29, 86, 66, 0]; // GS V B n

//     return bytes;
//   }

//   // ---------- Qty / line total helpers ----------
//   int _qtyOf(dynamic item) => int.tryParse("${item?.qty}") ?? 1;

//   double _rateOf(dynamic item) => double.tryParse("${item?.rate}") ?? 0;

//   String _money(double v) =>
//       v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Consumer<HomeProvider>(
//         builder: (context, home, child) => Container(
//           color: Colors.white,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: Column(
//                   children: [
//                     25.verticalSpace,
//                     _buildHeader(),
//                     20.verticalSpace,
//                             Expanded(
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(45.r),
//                                   color: Colors.white,
//                                 ),
//                                 child: Column(
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         IconButton(
//                                           onPressed:
//                                               () => Navigator.of(context).pop(),
//                                           icon: Icon(
//                                             Icons.arrow_back_rounded,
//                                             size: 80.w,
//                                           ),
//                                         ),
//                                         Text(
//                                           "Bill details",
//                                           style: Fontpalette.blackinter50400,
//                                         ),
//                                         IconButton(
//                                           onPressed:
//                                               () => Navigator.of(context).pop(),
//                                           icon: Icon(
//                                             color: Colors.white,
//                                             Icons.arrow_back_rounded,
//                                             size: 70.w,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     10.verticalSpace,
//                                     Container(
//                                       height: 2.h,
//                                       width: double.infinity,
//                                       color: HexColor("#D97000"),
//                                     ),
//                                     20.verticalSpace,
//                                     Expanded(
//                                       child: ListView.separated(
//                                         separatorBuilder:
//                                             (context, index) =>
//                                                 10.verticalSpace,
//                                         itemCount:
//                                             home
//                                                 .previewBillResponse
//                                                 ?.data
//                                                 ?.poojaDetails
//                                                 ?.length ??
//                                             0,
//                                         itemBuilder: (context, index) {
//                                           final item =
//                                               home
//                                                   .previewBillResponse
//                                                   ?.data
//                                                   ?.poojaDetails![index];
//                                           // The preview API doesn't echo the product
//                                           // name in the selected language, so fall back
//                                           // to the locally-tracked localized name.
//                                           final localPoojaName =
//                                               index < home.pooja.length
//                                                   ? home.pooja[index].pooja
//                                                   : null;
//                                           final productName =
//                                               "${localPoojaName ?? item?.pooja ?? ''}";

//                                           // Placeholder names (Kiosk User / BEVCO)
//                                           // are not real names - don't show them.
//                                           final rawDisplayName =
//                                               (index < home.pooja.length
//                                                   ? home.pooja[index].name
//                                                   : null) ??
//                                               item?.name;
//                                           final displayName =
//                                               _placeholderNames.contains(
//                                                     rawDisplayName,
//                                                   )
//                                                   ? ""
//                                                   : (rawDisplayName ?? "");

//                                           final qty = _qtyOf(item);
//                                           final rate = _rateOf(item);
//                                           final lineTotal = rate * qty;

//                                           return Container(
//                                             decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(16.r),
//                                               border: Border.all(
//                                                 color: HexColor("#AD9999"),
//                                               ),
//                                             ),
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 // ---- Product name + Qty badge + Remove ----
//                                                 Row(
//                                                   children: [
//                                                     Expanded(
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text(
//                                                             productName,
//                                                             style:
//                                                                 Fontpalette
//                                                                     .black45600,
//                                                           ),
//                                                           if (displayName
//                                                               .isNotEmpty)
//                                                             Text(
//                                                               displayName,
//                                                               style:
//                                                                   Fontpalette
//                                                                       .black38500,
//                                                             ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     10.horizontalSpace,
//                                                     // Qty badge
//                                                     Container(
//                                                       decoration: BoxDecoration(
//                                                         color: HexColor(
//                                                           "#FDEFD3",
//                                                         ),
//                                                         borderRadius:
//                                                             BorderRadius.circular(
//                                                               20.r,
//                                                             ),
//                                                       ),
//                                                       child: Text(
//                                                         "Qty: $qty",
//                                                         style:
//                                                             Fontpalette
//                                                                 .black45600,
//                                                       ).symmetricPadding(
//                                                         vertical: 5.h,
//                                                         horizontal: 25.w,
//                                                       ),
//                                                     ),
//                                                     20.horizontalSpace,
//                                                     // The Coconut line is always added
//                                                     // together with its Muttarukkal line
//                                                     // and removed with it, so it doesn't
//                                                     // get its own button.
//                                                     if (item?.poojaId ==
//                                                         HomeProvider
//                                                             .coconutPoojaId)
//                                                       SizedBox()
//                                                     else
//                                                       InkWell(
//                                                         onTap: () async {
//                                                           final isMuttarukkal =
//                                                               item?.poojaId ==
//                                                               HomeProvider
//                                                                   .muttarukkalPoojaId;
//                                                           if (isMuttarukkal) {
//                                                             await home.removeMuttarukkalGroup(
//                                                               val: Navigator.of(
//                                                                 context,
//                                                               ),
//                                                               index: index,
//                                                             );
//                                                           } else {
//                                                             await home.removePooja(
//                                                               val: Navigator.of(
//                                                                 context,
//                                                               ),
//                                                               index: index,
//                                                             );
//                                                           }
//                                                         },
//                                                         child: Container(
//                                                           decoration: BoxDecoration(
//                                                             borderRadius:
//                                                                 BorderRadius.circular(
//                                                                   20.r,
//                                                                 ),
//                                                             color: Color(0xFFD71920)
//                                                                 // const Color.fromARGB(
//                                                                 //   255,
//                                                                 //   238,
//                                                                 //   102,
//                                                                 //   23,
//                                                                 // ),
//                                                           ),
//                                                           child:
//                                                               home.poojaremoveloader ==
//                                                                       LoaderState
//                                                                           .loading
//                                                                   ? CircularProgressIndicator(
//                                                                     color:
//                                                                         Colors
//                                                                             .white,
//                                                                   ).horizontalPadding(
//                                                                     20.w,
//                                                                   )
//                                                                   : Text(
//                                                                     "Remove",
//                                                                     style:
//                                                                         Fontpalette
//                                                                             .white38500,
//                                                                   ).symmetricPadding(
//                                                                     vertical:
//                                                                         5.h,
//                                                                     horizontal:
//                                                                         20.w,
//                                                                   ),
//                                                         ),
//                                                       ),
//                                                   ],
//                                                 ),
//                                                 20.verticalSpace,
//                                                 Container(
//                                                   height: 1.h,
//                                                   width: double.infinity,
//                                                   color: HexColor("#C9BEBE"),
//                                                 ),
//                                                 // ---- Rate x Qty = Line total ----
//                                                 Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceBetween,
//                                                   children: [
//                                                     Text(
//                                                       "₹ ${_money(rate)}  x  $qty",
//                                                       style:
//                                                           Fontpalette
//                                                               .black45600,
//                                                     ),
//                                                     Text(
//                                                       "₹ ${_money(lineTotal)}",
//                                                       style:
//                                                           Fontpalette
//                                                               .black45600,
//                                                     ),
//                                                   ],
//                                                 ).verticalPadding(7.h),
//                                               ],
//                                             ).symmetricPadding(
//                                               vertical: 15.h,
//                                               horizontal: 60.w,
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   ],
//                                 ).horizontalPadding(60.w).verticalPadding(20.h),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Column(
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Total Amount",
//                                     style: Fontpalette.blackinter50400,
//                                   ),
//                                   Text(
//                                     "₹ ${home.grossamount?.toStringAsFixed(0)}",
//                                     style: Fontpalette.black60700,
//                                   ),
//                                 ],
//                               ),
//                               ValueListenableBuilder<bool>(
//                                 valueListenable: isEnabled,
//                                 builder:
//                                     (context, value, child) => InkWell(
//                                       // onTap: () async {
//                                       //   isEnabled.value = true;
//                                       //   String? selectedPaymentMode =
//                                       //       await selectPaymentMode(context);
//                                       //   print(
//                                       //     "Selected Payment Mode: $selectedPaymentMode",
//                                       //   );
//                                       //   if (selectedPaymentMode == null) {
//                                       //     isEnabled.value = false;
//                                       //     return;
//                                       //   }
//                                       //   showWaitingDialog();
//                                       //   final paymentStatus =
//                                       //       await saleTransaction(
//                                       //         home.grossamount?.toStringAsFixed(
//                                       //           2,
//                                       //         ),
//                                       //         selectedPaymentMode,
//                                       //       );
//                                       //   Navigator.pop(context); // Dismiss the waiting dialog

//                                       //   bool connected =
//                                       //       await PrinterService.connect();
//                                       //   print(
//                                       //     "Payment Status..button: $paymentStatus",
//                                       //   );
//                                       //   if (paymentStatus == "timeout") {
//                                       //     isEnabled.value = false;
//                                       //     Helpers.successToast(
//                                       //       "Payment timed out. Please try again.",
//                                       //     );
//                                       //     return;
//                                       //   }
//                                       //   if (paymentStatus == "success") {
//                                       //     await home.saveBill(
//                                       //       transid: "test",
//                                       //       paymentMode:
//                                       //           selectedPaymentMode == "CARD"
//                                       //               ? 4
//                                       //               : 6,
//                                       //       onSuccess: () async {
//                                       //         Helpers.successToast(
//                                       //           home
//                                       //                   .saveBillResponse
//                                       //                   ?.message ??
//                                       //               'Bill Saved',
//                                       //         );
//                                       //         DateTime parsedDate =
//                                       //             DateTime.parse(
//                                       //               home
//                                       //                       .saveBillResponse
//                                       //                       ?.summary
//                                       //                       ?.billDate ??
//                                       //                   '',
//                                       //             );

//                                       //         // Format: dd-MM-yyyy HH:mm:ss
//                                       //         String formatted = DateFormat(
//                                       //           'dd-MM-yyyy HH:mm:ss',
//                                       //         ).format(parsedDate);
//                                       //         if (connected) {
//                                       //           final templeData =
//                                       //               home
//                                       //                   .saveBillResponse
//                                       //                   ?.temple;
//                                       //           // Malayalam selected (lanid != 1) and a
//                                       //           // translated name is available — otherwise
//                                       //           // fall back to the English name.
//                                       //           final templeName =
//                                       //               widget.lanid != 1 &&
//                                       //                       (templeData
//                                       //                               ?.nameMal
//                                       //                               ?.isNotEmpty ??
//                                       //                           false)
//                                       //                   ? templeData!.nameMal
//                                       //                   : templeData?.name;
//                                       //           await PrinterService.printReceipt(
//                                       //             temple: templeName,
//                                       //             templeAddress:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.temple
//                                       //                     ?.addressLine1 ??
//                                       //                 '',
//                                       //             templePlace:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.temple
//                                       //                     ?.addressLine2 ??
//                                       //                 '',
//                                       //             today: formatted,
//                                       //             id:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.summary
//                                       //                     ?.id,
//                                       //             mode:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.summary
//                                       //                     ?.mode
//                                       //                     .toString(),
//                                       //             total:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.summary
//                                       //                     ?.total
//                                       //                     .toString(),
//                                       //             website:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.temple
//                                       //                     ?.website ??
//                                       //                 '',
//                                       //             items:
//                                       //                 home
//                                       //                     .pooja
//                                       //                     .asMap()
//                                       //                     .entries
//                                       //                     .map(
//                                       //                       (entry) => {
//                                       //                         "personId":
//                                       //                             entry.key +
//                                       //                             1, // index
//                                       //                         "personName":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .name,
//                                       //                         "deity":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .diety,
//                                       //                         "star":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .star,
//                                       //                         "pooja":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .pooja,
//                                       //                         "qty":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .qty,
//                                       //                         "rate":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .rate,
//                                       //                         "date":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .date,
//                                       //                         "address":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .address,
//                                       //                       },
//                                       //                     )
//                                       //                     .toList(),
//                                       //           );
//                                       //           isEnabled.value = false;
//                                       //           Navigator.pushAndRemoveUntil(
//                                       //             context,
//                                       //             MaterialPageRoute(
//                                       //               builder:
//                                       //                   (context) =>
//                                       //                       MyHomePage(),
//                                       //             ),
//                                       //             (route) => false,
//                                       //           );
//                                       //         } else {
//                                       //           Helpers.successToast(
//                                       //             "Failed to connect to printer. Bill saved but printing failed.",
//                                       //           );
//                                       //           isEnabled.value = false;
//                                       //           Navigator.pushAndRemoveUntil(
//                                       //             context,
//                                       //             MaterialPageRoute(
//                                       //               builder:
//                                       //                   (context) =>
//                                       //                       MyHomePage(),
//                                       //             ),
//                                       //             (route) => false,
//                                       //           );
//                                       //         }
//                                       //       },
//                                       //       onFailure: () async {
//                                       //         isEnabled.value = false;
//                                       //       },
//                                       //     );
//                                       //   } else {
//                                       //     isEnabled.value = false;
//                                       //     showPaymentStatusDialog(
//                                       //       "Payment failed",
//                                       //     );
//                                       //   }
//                                       // },


//                                       onTap: () async {
//   if (isEnabled.value) return;
//   isEnabled.value = true;

//   // 1) Save the bill first so a printer problem can never block it.
//   await home.saveBill(
//     transid: "BEVCO",
//     paymentMode: 4,
//     onSuccess: () async {
//       Helpers.successToast(
//         home.saveBillResponse?.message ?? 'Bill Saved',
//       );

//       // 2) Print. Any failure here is non-fatal because the bill is already saved.
//       try {
//         final connected = await PrinterService.connect();

//         if (connected) {
//           final templeData = home.saveBillResponse?.temple;

//           final templeName =
//               widget.lanid != 1 &&
//                       (templeData?.nameMal?.isNotEmpty ?? false)
//                   ? templeData!.nameMal
//                   : templeData?.name;

//           final billDate = home.saveBillResponse?.summary?.billDate;
//           final formatted = (billDate != null && billDate.isNotEmpty)
//               ? DateFormat('dd-MM-yyyy HH:mm:ss')
//                   .format(DateTime.parse(billDate))
//               : DateFormat('dd-MM-yyyy HH:mm:ss').format(DateTime.now());

//           await PrinterService.printReceipt(
//             temple: templeName,
//             templeAddress: templeData?.addressLine1 ?? '',
//             templePlace: templeData?.addressLine2 ?? '',
//             today: formatted,
//             id: home.saveBillResponse?.summary?.id,
//             mode: home.saveBillResponse?.summary?.mode?.toString(),
//             total: home.saveBillResponse?.summary?.total?.toString(),
//             website: templeData?.website ?? '',
//             items: home.pooja.map((p) => {
//                   "deity": p.diety,
//                   "pooja": p.pooja,
//                   "qty": p.qty,
//                   "rate": p.rate,
//                   "date": p.date,
//                   "address": p.address,
//                 }).toList(),
//           );
//         } else {
//           Helpers.successToast(
//             "Failed to connect to printer. Bill saved but printing failed.",
//           );
//         }
//       } catch (e, st) {
//         debugPrint("Print error: $e");
//         debugPrintStack(stackTrace: st);
//         Helpers.successToast("Bill saved, but printing failed");
//       }

//       isEnabled.value = false;
//       if (mounted) {
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => MyHomePage()),
//           (route) => false,
//         );
//       }
//     },
//     onFailure: () async {
//       isEnabled.value = false;
//       Helpers.successToast("Bill saving failed");
//     },
//   );

//   // saveBill returns without calling any callback when the device is offline.
//   // Without this, the button would stay stuck on the loader.
//   if (isEnabled.value && !home.successave && home.saveBillResponse == null) {
//     isEnabled.value = false;
//   }
// },
                                      
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(
//                                             27.r,
//                                           ),
//                                           color: Color(0xFFD71920),
//                                         ),
//                                         child:
//                                             isEnabled.value == true
//                                                 ? CircularProgressIndicator(
//                                                   color: Colors.white,
//                                                 ).horizontalPadding(20.w)
//                                                 : Text(
//                                                   "Continue",
//                                                   style: Fontpalette.white50700,
//                                                 ).symmetricPadding(
//                                                   vertical: 18.h,
//                                                   horizontal: 150.w,
//                                                 ),
//                                       ),
//                                     ),
//                               ),
//                             ],
//                           ),
//                           20.verticalSpace,
//                         ],
//                       ).horizontalPadding(100.w),
//                     ],
//                   ).horizontalPadding(90.w).topPadding(40.h).bottomPadding(5.h),
        
//               ),
//             ),
//     );
//   }


//   // ---------------- HEADER ----------------
//   Widget _buildHeader() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 60.w, vertical: 15.h),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(30.r),
//         border: Border.all(color: Colors.black),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "BEVCO",
//                 style: TextStyle(
//                   color: Color(0xFFD71920),
//                   fontSize: 50.sp,
//                   fontWeight: FontWeight.w800,
//                   letterSpacing: 4,
//                 ),
//               ),
//               Text(
//                 "Select your products",
//                 style: TextStyle(color: Colors.black, fontSize: 30.sp),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 70.h,
//             width: 250.w,
//             child: Image.asset(
//               "assets/images/bevco_logo.png",
//               fit: BoxFit.contain,
//               errorBuilder: (_, __, ___) => const SizedBox(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void showWaitingDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.r),
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             CircularProgressIndicator(color: HexColor("#EC5002")),
//             20.verticalSpace,
//             Text(
//               "Waiting for payment...",
//               textAlign: TextAlign.center,
//               style: Fontpalette.blackinter45400,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:kiosk/color_pallatte.dart';
import 'package:kiosk/extension.dart';
import 'package:kiosk/fontpallate.dart';
import 'package:kiosk/models/save_bill_body.dart';
import 'package:kiosk/print_service.dart';
import 'package:kiosk/provider/homeprovider.dart';
import 'package:kiosk/services/app_exceptions.dart';
import 'package:kiosk/services/helpers.dart';
import 'package:kiosk/services/provider_helper_class.dart';
import 'package:kiosk/view/homepage.dart';
import 'package:provider/provider.dart';

// ---- PAYMENT IMPORTS (Worldline) ----
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:kiosk/view/encrypt.dart';

class PreviewScreen extends StatefulWidget {
  const PreviewScreen({super.key, this.lanid});
  final int? lanid;
  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  final ValueNotifier<bool> isEnabled = ValueNotifier<bool>(false);

  // Placeholder names sent to the API (not real customer names) - never shown.
  static const List<String> _placeholderNames = ["Kiosk User", "BEVCO"];

  // ===================== PAYMENT (WORLDLINE) =====================

  Future<String?> selectPaymentMode(BuildContext context) async {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text("Select Payment Mode", style: TextStyle(fontSize: 60.sp)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE65C00),
                  side: const BorderSide(color: Color(0xFFE65C00), width: 1.5),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => Navigator.pop(context, "CARD"),
                child: Text("Card", style: TextStyle(fontSize: 56.sp)),
              ),
              20.verticalSpace,
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE65C00),
                  side: const BorderSide(color: Color(0xFFE65C00), width: 1.5),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => Navigator.pop(context, "UPI"),
                child: Text("UPI", style: TextStyle(fontSize: 56.sp)),
              ),
              30.verticalSpace,
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.grey,
                  minimumSize: const Size(double.infinity, 55),
                  side: const BorderSide(color: Colors.grey, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  isEnabled.value = false;
                  Navigator.pop(context, null);
                },
                child: Text("Cancel", style: TextStyle(fontSize: 58.sp)),
              ),
            ],
          ),
        );
      },
    );
  }

//  Future<String> checkStatus(String urn, String tid) async {
//     final body = {"urn": urn, "tid": tid};
//     print("Original Request: $body");
//     final encryptedData = WorldlineEncryption.encryptRequest(body);

//     final response = await http.post(
//       Uri.parse('https://bouat.mrlpay.com/pcpos4/StatusCheck.php?source=629'),
//       headers: {'Content-Type': 'application/json'},
//       body: encryptedData,
//     );
//     final jsonResponse = jsonDecode(response.body);
//     final encrypted = jsonResponse['data'];
//     final decrypt = WorldlineEncryption.decryptResponse(encrypted);

//     final data = jsonDecode(decrypt);
//     return data['status'];
//   }




  Future<String> checkStatus(String urn, String tid) async {
    final body = {"urn": urn, "tid": tid};
    print("Original Request: $body");
    final encryptedData = WorldlineEncryption.encryptRequest(body);

    final response = await http.post(
      Uri.parse('https://lb.mrlpay.com/pcpos4/StatusCheck.php?source=941'),
      headers: {'Content-Type': 'application/json'},
      body: encryptedData,
    );
    final rawBody = response.body.trim();
    // Worldline replies with plain text (not JSON) for bad requests,
    // e.g. "URN or additional_attribute1 required".
    if (!rawBody.startsWith('{')) {
      throw Exception(rawBody);
    }
    final jsonResponse = jsonDecode(rawBody);
    final encrypted = jsonResponse['data'];
    final decrypt = WorldlineEncryption.decryptResponse(encrypted);

    final data = jsonDecode(decrypt);
    return data['status']?.toString() ?? "";
  }


  Future<String> waitForPaymentStatus(
    String urn,
    String tid, {
    Duration timeout = const Duration(minutes: 3),
    int maxConsecutiveErrors = 3,
  }) async {
    final deadline = DateTime.now().add(timeout);
    int errors = 0;
    while (DateTime.now().isBefore(deadline)) {
      try {
        final status = (await checkStatus(urn, tid)).toLowerCase();
        debugPrint("Status: $status");
        errors = 0;

        if (status == "success") return "success";
        if (status == "failed") return "failed";
      } catch (e) {
        debugPrint("Status check error: $e");
        errors++;
        if (errors >= maxConsecutiveErrors) return "failed";
      }

      await Future.delayed(const Duration(seconds: 5));
    }
    return "timeout";
  }

    // saleTransaction(String? amt, String? mode) async {
  // Future<({String status, String? urn, String? message})> saleTransaction(
  //   String? amt,
  //   String? mode,
  // ) async {
  //   final request = {
  //     "tid": "2462204U",
  //     "amount": amt,
  //     "organization_code": "Retail",
  //     "invoiceNumber": "",
  //     "rrn": "",
  //     "type": mode == "CARD" ? "SALE" : "SALE-UPI",
  //     "cb_amt": "",
  //     "app_code": "",
  //     "tokenisedValue": "",
  //     "actionId": mode == "CARD" ? "1" : "133",
  //     "request_urn": "",
  //   };
  //   print("Original Request: $request");

  //   final encryptedData = WorldlineEncryption.encryptRequest(request);

  //   final response = await http.post(
  //     Uri.parse(
  //       'https://bouat.mrlpay.com/pcpos4/TransactionRequest.php?source=629',
  //     ),
  //     headers: {'Content-Type': 'application/json'},
  //     body: encryptedData,
  //   );

  //   final jsonResponse = jsonDecode(response.body);

  //   final encrypted = jsonResponse['data'];
  //   final decrypt = WorldlineEncryption.decryptResponse(encrypted);
  //   print("decrypt json: $decrypt");
  //   // if (decrypt == null || decrypt.startsWith("Error")) {
  //   //   print("Decryption failed: $decrypt");
  //   //   isEnabled.value = false;
  //   //   Helpers.successToast("Payment failed. Please try again.");
  //   //   return;
  //   // }
  //   final data = jsonDecode(decrypt);
  //   // final String urn = data['urn'];
  //   // final String tid = data['tid'];
  //   // return await waitForPaymentStatus(urn, tid);
  //   final String responseCode = data['response_code']?.toString() ?? '';
  //   final String? responseMessage = data['response_message']?.toString();
  //   final String urn = data['urn']?.toString() ?? '';
  //   final String tid = data['tid']?.toString() ?? '';

  //   // Request rejected by the gateway (e.g. TID not enabled for PCPOS):
  //   // there is no URN to poll, so fail right away with its message.
  //   if (responseCode != "0" || urn.isEmpty) {
  //     debugPrint("Sale rejected: [$responseCode] $responseMessage");
  //     return (status: "failed", urn: null, message: responseMessage);
  //   }

  //   final status = await waitForPaymentStatus(urn, tid);
  //   return (status: status, urn: urn, message: null);
  // }




  Future<({String status, String? urn, String? message})> saleTransaction(
    String? amt,
    String? mode,
  ) async {
    final request = {
      "tid": "3598102A",  
      "amount": amt,
      "organization_code": "Retail",
      "invoiceNumber": "",
      "rrn": "",
      "type": mode == "CARD" ? "SALE" : "SALE-UPI",
      "cb_amt": "",
      "app_code": "",
      "tokenisedValue": "",
      "actionId": mode == "CARD" ? "1" : "133",
      "request_urn": "",
    };
    print("Original Request: $request");

    final encryptedData = WorldlineEncryption.encryptRequest(request);

    final response = await http.post(
      Uri.parse(
        'https://lb.mrlpay.com/pcpos4/TransactionRequest.php?source=941',
      ),
      headers: {'Content-Type': 'application/json'},
      body: encryptedData,
    );

    final jsonResponse = jsonDecode(response.body);

    final encrypted = jsonResponse['data'];
    final decrypt = WorldlineEncryption.decryptResponse(encrypted);
    print("decrypt json: $decrypt");
    // if (decrypt == null || decrypt.startsWith("Error")) {
    //   print("Decryption failed: $decrypt");
    //   isEnabled.value = false;
    //   Helpers.successToast("Payment failed. Please try again.");
    //   return;
    // }
    final data = jsonDecode(decrypt);
    final String responseCode = data['response_code']?.toString() ?? '';
    final String? responseMessage = data['response_message']?.toString();
    final String urn = data['urn']?.toString() ?? '';
    final String tid = data['tid']?.toString() ?? '';

    // Request rejected by the gateway (e.g. "POS Terminal not available"):
    // there is no URN to poll, so fail right away.
    if (responseCode != "0" || urn.isEmpty) {
      debugPrint("Sale rejected: [$responseCode] $responseMessage");
      return (status: "failed", urn: null, message: responseMessage);
    }

    final status = await waitForPaymentStatus(urn, tid);
    return (status: status, urn: urn, message: null);
  }

  void showPaymentStatusDialog(String message, {bool isSuccess = false}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSuccess ? Icons.check_circle : Icons.error_outline,
              color: isSuccess ? Colors.green : Colors.red,
              size: 60.h,
            ),
            20.verticalSpace,
            Text(
              message,
              textAlign: TextAlign.center,
              style: Fontpalette.blackinter45400,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK", style: Fontpalette.blackinter45400),
          ),
        ],
      ),
    );
  }

  void showWaitingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: HexColor("#EC5002")),
            20.verticalSpace,
            Text(
              "Waiting for payment...",
              textAlign: TextAlign.center,
              style: Fontpalette.blackinter45400,
            ),
          ],
        ),
      ),
    );
  }

  // PAYMENT FLOW: select mode -> Worldline sale -> saveBill -> print -> home
  Future<void> _onContinuePressedWithPayment(HomeProvider home) async {
    if (isEnabled.value) return;
    isEnabled.value = true;

    final selectedPaymentMode = await selectPaymentMode(context);
    if (selectedPaymentMode == null || !mounted) {
      isEnabled.value = false;
      return;
    }

    showWaitingDialog();
    ({String status, String? urn, String? message}) payment;
    try {
      payment = await saleTransaction(
        home.grossamount?.toStringAsFixed(2),
        selectedPaymentMode,
      );
    } catch (e, st) {
      debugPrint("Payment error: $e");
      debugPrintStack(stackTrace: st);
      payment = (status: "error", urn: null, message: null);
    }
    if (mounted) Navigator.pop(context); // dismiss waiting dialog
    if (!mounted) return;

    if (payment.status != "success") {
      isEnabled.value = false;
      showPaymentStatusDialog(
        payment.status == "timeout"
            ? "Payment timed out. Please try again."
            : (payment.message?.isNotEmpty ?? false)
                ? "Payment failed: ${payment.message}"
                : "Payment failed",
      );
      return;
    }

    // Payment successful -> connect printer -> save bill -> print.
    bool connected = false;
    try {
      connected = await PrinterService.connect();
    } catch (e) {
      debugPrint("Printer connect error: $e");
    }

    bool handled = false;

    await home.saveBill(
      transid: payment.urn ?? "",
      paymentMode: selectedPaymentMode == "CARD" ? 4 : 6,
      onSuccess: () async {
        handled = true;
        Helpers.successToast(home.saveBillResponse?.message ?? 'Bill Saved');

        if (connected) {
          try {
            final templeData = home.saveBillResponse?.temple;

            // Malayalam selected (lanid != 1) and a translated name is
            // available - otherwise fall back to the English name.
            final templeName =
                widget.lanid != 1 && (templeData?.nameMal?.isNotEmpty ?? false)
                    ? templeData!.nameMal
                    : templeData?.name;

            final billDate = home.saveBillResponse?.summary?.billDate;
            final formatted = (billDate != null && billDate.isNotEmpty)
                ? DateFormat('dd-MM-yyyy HH:mm:ss')
                    .format(DateTime.parse(billDate))
                : DateFormat('dd-MM-yyyy HH:mm:ss').format(DateTime.now());

            await PrinterService.printReceipt(
              temple: templeName,
              templeAddress: templeData?.addressLine1 ?? '',
              templePlace: templeData?.addressLine2 ?? '',
              today: formatted,
              id: home.saveBillResponse?.summary?.id,
              mode: home.saveBillResponse?.summary?.mode?.toString(),
              total: home.saveBillResponse?.summary?.total?.toString(),
              website: templeData?.website ?? '',
              billImage: home.saveBillResponse?.billimage,
              items: _mergePrintItems(home.pooja),
            );
          } catch (e, st) {
            debugPrint("Print error: $e");
            debugPrintStack(stackTrace: st);
            Helpers.successToast("Bill saved, but printing failed");
          }
        } else {
          Helpers.successToast(
            "Failed to connect to printer. Bill saved but printing failed.",
          );
        }

        isEnabled.value = false;
        _goHome();
      },
      onFailure: () async {
        handled = true;
        isEnabled.value = false;
        // Money was taken but the bill didn't save - show the URN so staff
        // can reconcile it.
        showPaymentStatusDialog(
          "Payment received but bill saving failed.\n"
          "Reference: ${payment.urn ?? '-'}",
        );
      },
      onError: (e) {
        handled = true;
        isEnabled.value = false;
        if (!mounted) return;
        // On a timeout the server may still have saved the bill, so don't
        // tell staff it failed - ask them to check before billing again.
        showPaymentStatusDialog(
          e is ApiNotRespondingException
              ? "Payment received. Server did not respond in time - "
                  "the bill may or may not be saved. Please check before "
                  "billing again.\nReference: ${payment.urn ?? '-'}"
              : "Payment received but bill saving failed.\n"
                  "Reference: ${payment.urn ?? '-'}",
        );
      },
    );

    // saveBill returns without calling any callback when the device is offline.
    if (!handled) {
      isEnabled.value = false;
      if (mounted) {
        showPaymentStatusDialog(
          "Payment received but bill could not be saved (offline).\n"
          "Reference: ${payment.urn ?? '-'}",
        );
      }
    }
  }

  // =================== END PAYMENT (WORLDLINE) ===================

  void _goHome() {
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => MyHomePage()),
      (route) => false,
    );
  }

//   // NO-PAYMENT FLOW (COMMENTED OUT - bill save without payment): connect -> saveBill -> print -> home
  Future<void> _onContinuePressed(HomeProvider home) async {
    if (isEnabled.value) return;
    isEnabled.value = true;

    bool connected = false;
    try {
      connected = await PrinterService.connect();
    } catch (e) {
      debugPrint("Printer connect error: $e");
    }

    bool handled = false;

    await home.saveBill(
      transid: "BEVCO",
      paymentMode: 4,
      onSuccess: () async {
        handled = true;
        Helpers.successToast(home.saveBillResponse?.message ?? 'Bill Saved');

        if (connected) {
          try {
            final templeData = home.saveBillResponse?.temple;

            // Malayalam selected (lanid != 1) and a translated name is
            // available - otherwise fall back to the English name.
            final templeName =
                widget.lanid != 1 && (templeData?.nameMal?.isNotEmpty ?? false)
                    ? templeData!.nameMal
                    : templeData?.name;

            final billDate = home.saveBillResponse?.summary?.billDate;
            final formatted = (billDate != null && billDate.isNotEmpty)
                ? DateFormat('dd-MM-yyyy HH:mm:ss')
                    .format(DateTime.parse(billDate))
                : DateFormat('dd-MM-yyyy HH:mm:ss').format(DateTime.now());

            await PrinterService.printReceipt(
              temple: templeName,
              templeAddress: templeData?.addressLine1 ?? '',
              templePlace: templeData?.addressLine2 ?? '',
              today: formatted,
              id: home.saveBillResponse?.summary?.id,
              mode: home.saveBillResponse?.summary?.mode?.toString(),
              total: home.saveBillResponse?.summary?.total?.toString(),
              website: templeData?.website ?? '',
              billImage: home.saveBillResponse?.billimage,
              items: home.pooja
                  .map((p) => {
                        "deity": p.diety,
                        "pooja": p.pooja,
                        "qty": p.qty,
                        "rate": p.rate,
                        "date": p.date,
                        "address": p.address,
                      })
                  .toList(),
            );
          } catch (e, st) {
            debugPrint("Print error: $e");
            debugPrintStack(stackTrace: st);
            Helpers.successToast("Bill saved, but printing failed");
          }
        } else {
          Helpers.successToast(
            "Failed to connect to printer. Bill saved but printing failed.",
          );
        }

        isEnabled.value = false;
        _goHome();
      },
      onFailure: () async {
        handled = true;
        isEnabled.value = false;
        Helpers.successToast("Bill saving failed");
      },
    );

    // saveBill returns without calling any callback when the device is offline.
    // Without this the button would stay stuck on the loader.
    if (!handled) {
      isEnabled.value = false;
    }
  }

  // ---------- Qty / line total helpers ----------
  int _qtyOf(dynamic item) => int.tryParse("${item?.qty}") ?? 1;

  // Qty with - / + buttons; - stops at 1 (the Remove button takes the line
  // out). Muttarukkal/Coconut are a fixed pair, so they only show the qty.
  Widget _buildQtyStepper({
    required HomeProvider home,
    required int index,
    required int qty,
    required bool editable,
  }) {
    final busy = home.poojaremoveloader == LoaderState.loading;

    Widget stepButton(IconData icon, bool enabled, VoidCallback onTap) {
      return InkWell(
        onTap: enabled && !busy ? onTap : null,
        borderRadius: BorderRadius.circular(40.r),
        child: Container(
          width: 70.w,
          height: 70.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: enabled ? HexColor("#D97000") : HexColor("#C9BEBE"),
          ),
          child: Icon(icon, color: Colors.white, size: 45.w),
        ),
      );
    }

    final qtyText = Text("$qty", style: Fontpalette.black45600)
        .symmetricPadding(vertical: 5.h, horizontal: 25.w);

    if (!editable) {
      return Container(
        decoration: BoxDecoration(
          color: HexColor("#FDEFD3"),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: qtyText,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        stepButton(
          Icons.remove,
          qty > 1,
          () => home.changePoojaQty(index: index, delta: -1),
        ),
        qtyText,
        stepButton(
          Icons.add,
          true,
          () => home.changePoojaQty(index: index, delta: 1),
        ),
      ],
    );
  }

  // Same product scanned more than once prints as a single line.
  List<Map<String, dynamic>> _mergePrintItems(List<PoojaDetails> items) {
    final merged = <String, Map<String, dynamic>>{};
    for (final p in items) {
      final rate = num.tryParse(p.rate?.toString() ?? '') ?? 0;
      final qty = p.qty ?? 1;
      final key = "${p.poojaId ?? p.pooja}|$rate";
      final line = merged.putIfAbsent(key, () => {
            "pooja": p.pooja ?? '',
            "qty": 0,
            "rate": rate,
          });
      line["qty"] = (line["qty"] as int) + qty;
    }
    for (final line in merged.values) {
      line["amount"] = (line["qty"] as int) * (line["rate"] as num);
    }
    return merged.values.toList();
  }

  double _rateOf(dynamic item) => double.tryParse("${item?.rate}") ?? 0;

  String _money(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<HomeProvider>(
        builder: (context, home, child) => Container(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  children: [
                    25.verticalSpace,
                    _buildHeader(),
                    20.verticalSpace,
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(45.r),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: Icon(
                                    Icons.arrow_back_rounded,
                                    size: 80.w,
                                  ),
                                ),
                                Text(
                                  "Bill details",
                                  style: Fontpalette.blackinter50400,
                                ),
                                IconButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: Icon(
                                    color: Colors.white,
                                    Icons.arrow_back_rounded,
                                    size: 70.w,
                                  ),
                                ),
                              ],
                            ),
                            10.verticalSpace,
                            Container(
                              height: 2.h,
                              width: double.infinity,
                              color: HexColor("#D97000"),
                            ),
                            20.verticalSpace,
                            Expanded(
                              child: ListView.separated(
                                separatorBuilder: (context, index) =>
                                    10.verticalSpace,
                                itemCount: home.previewBillResponse?.data
                                        ?.poojaDetails?.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  final item = home.previewBillResponse?.data
                                      ?.poojaDetails![index];

                                  // The preview API doesn't echo the product
                                  // name in the selected language, so fall back
                                  // to the locally-tracked localized name.
                                  final localPoojaName =
                                      index < home.pooja.length
                                          ? home.pooja[index].pooja
                                          : null;
                                  final productName =
                                      "${localPoojaName ?? item?.pooja ?? ''}";

                                  // Placeholder names (Kiosk User / BEVCO)
                                  // are not real names - don't show them.
                                  final rawDisplayName =
                                      (index < home.pooja.length
                                              ? home.pooja[index].name
                                              : null) ??
                                          item?.name;
                                  final displayName =
                                      _placeholderNames.contains(rawDisplayName)
                                          ? ""
                                          : (rawDisplayName ?? "");

                                  final qty = _qtyOf(item);
                                  final rate = _rateOf(item);
                                  final lineTotal = rate * qty;

                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.r),
                                      border: Border.all(
                                        color: HexColor("#AD9999"),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // ---- Product name + Qty badge + Remove ----
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    productName,
                                                    style: Fontpalette
                                                        .black45600,
                                                  ),
                                                  if (displayName.isNotEmpty)
                                                    Text(
                                                      displayName,
                                                      style: Fontpalette
                                                          .black38500,
                                                    ),
                                                ],
                                              ),
                                            ),
                                            10.horizontalSpace,
                                            // Qty badge
                                            _buildQtyStepper(
                                              home: home,
                                              index: index,
                                              qty: qty,
                                              editable: item?.poojaId !=
                                                      HomeProvider.muttarukkalPoojaId &&
                                                  item?.poojaId != HomeProvider.coconutPoojaId,
                                            ),
                                            20.horizontalSpace,
                                            // The Coconut line is always added
                                            // together with its Muttarukkal line
                                            // and removed with it, so it doesn't
                                            // get its own button.
                                            if (item?.poojaId ==
                                                HomeProvider.coconutPoojaId)
                                              const SizedBox()
                                            else
                                              InkWell(
                                                onTap: () async {
                                                  final isMuttarukkal =
                                                      item?.poojaId ==
                                                          HomeProvider
                                                              .muttarukkalPoojaId;
                                                  if (isMuttarukkal) {
                                                    await home
                                                        .removeMuttarukkalGroup(
                                                      val: Navigator.of(
                                                        context,
                                                      ),
                                                      index: index,
                                                    );
                                                  } else {
                                                    await home.removePooja(
                                                      val: Navigator.of(
                                                        context,
                                                      ),
                                                      index: index,
                                                    );
                                                  }
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                      20.r,
                                                    ),
                                                    color:
                                                        const Color(0xFFD71920),
                                                  ),
                                                  child: home.poojaremoveloader ==
                                                          LoaderState.loading
                                                      ? CircularProgressIndicator(
                                                          color: Colors.white,
                                                        ).horizontalPadding(
                                                          20.w,
                                                        )
                                                      : Text(
                                                          "Remove",
                                                          style: Fontpalette
                                                              .white38500,
                                                        ).symmetricPadding(
                                                          vertical: 5.h,
                                                          horizontal: 20.w,
                                                        ),
                                                ),
                                              ),
                                          ],
                                        ),
                                        20.verticalSpace,
                                        Container(
                                          height: 1.h,
                                          width: double.infinity,
                                          color: HexColor("#C9BEBE"),
                                        ),
                                        // ---- Rate x Qty = Line total ----
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "₹ ${_money(rate)}  x  $qty",
                                              style: Fontpalette.black45600,
                                            ),
                                            Text(
                                              "₹ ${_money(lineTotal)}",
                                              style: Fontpalette.black45600,
                                            ),
                                          ],
                                        ).verticalPadding(7.h),
                                      ],
                                    ).symmetricPadding(
                                      vertical: 15.h,
                                      horizontal: 60.w,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ).horizontalPadding(60.w).verticalPadding(20.h),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Total Amount",
                            style: Fontpalette.blackinter50400,
                          ),
                          Text(
                            "₹ ${home.grossamount?.toStringAsFixed(0)}",
                            style: Fontpalette.black60700,
                          ),
                        ],
                      ),
                      ValueListenableBuilder<bool>(
                        valueListenable: isEnabled,
                        builder: (context, value, child) => InkWell(
                          // With payment (Worldline):
                        // onTap: () => _onContinuePressedWithPayment(home),
                          // Testing without payment (no-payment flow is commented out above):
                          onTap: () => _onContinuePressed(home),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(27.r),
                              color: const Color(0xFFD71920),
                            ),
                            child: value
                                ? CircularProgressIndicator(
                                    color: Colors.white,
                                  ).horizontalPadding(20.w)
                                : Text(
                                    "Continue",
                                    style: Fontpalette.white50700,
                                  ).symmetricPadding(
                                    vertical: 18.h,
                                    horizontal: 150.w,
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  20.verticalSpace,
                ],
              ).horizontalPadding(100.w),
            ],
          ).horizontalPadding(90.w).topPadding(40.h).bottomPadding(5.h),
        ),
      ),
    );
  }

  // ---------------- HEADER ----------------
  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 60.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: Colors.black),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "BEVCO",
                style: TextStyle(
                  color: const Color(0xFFD71920),
                  fontSize: 50.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 4,
                ),
              ),
              Text(
                "Select your products",
                style: TextStyle(color: Colors.black, fontSize: 30.sp),
              ),
            ],
          ),
          SizedBox(
            height: 70.h,
            width: 250.w,
            child: Image.asset(
              "assets/images/bevco_logo.png",
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const SizedBox(),
            ),
          ),
        ],
      ),
    );
  }
}








// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:http/http.dart' as http;
// import 'package:intl/intl.dart' show DateFormat;
// import 'package:kiosk/color_pallatte.dart';
// import 'package:kiosk/extension.dart';
// import 'package:kiosk/fontpallate.dart';
// import 'package:kiosk/models/save_bill_body.dart';
// import 'package:kiosk/print_service.dart';
// import 'package:kiosk/provider/homeprovider.dart';
// import 'package:kiosk/services/helpers.dart';
// import 'package:kiosk/services/provider_helper_class.dart';
// import 'package:kiosk/view/encrypt.dart';
// import 'package:kiosk/view/homepage.dart';
// import 'package:provider/provider.dart';

// class PreviewScreen extends StatefulWidget {
//   const PreviewScreen({super.key, this.lanid});
//   final int? lanid;
//   @override
//   State<PreviewScreen> createState() => _PreviewScreenState();
// }

// class _PreviewScreenState extends State<PreviewScreen> {
//   final ValueNotifier<bool> isEnabled = ValueNotifier<bool>(false);

//   // Placeholder names sent to the API (not real customer names) - never shown.
//   static const List<String> _placeholderNames = ["Kiosk User", "BEVCO"];

//   @override
//   void initState() {
//     super.initState();
//   }

//   Future<String?> selectPaymentMode(BuildContext context) async {
//     return showDialog<String>(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Select Payment Mode", style: TextStyle(fontSize: 60.sp)),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: const Color(0xFFE65C00),
//                   side: const BorderSide(color: Color(0xFFE65C00), width: 1.5),
//                   minimumSize: const Size(double.infinity, 55),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () => Navigator.pop(context, "CARD"),
//                 child: Text("Card", style: TextStyle(fontSize: 56.sp)),
//               ),
//               20.verticalSpace,
//               OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: const Color(0xFFE65C00),
//                   side: const BorderSide(color: Color(0xFFE65C00), width: 1.5),
//                   minimumSize: const Size(double.infinity, 55),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () => Navigator.pop(context, "UPI"),
//                 child: Text("UPI", style: TextStyle(fontSize: 56.sp)),
//               ),
//               30.verticalSpace,
//               TextButton(
//                 style: TextButton.styleFrom(
//                   foregroundColor: Colors.grey,
//                   minimumSize: const Size(double.infinity, 55),
//                   side: const BorderSide(color: Colors.grey, width: 1.5),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () {
//                   isEnabled.value = false;
//                   Navigator.pop(context, null);
//                 },
//                 child: Text("Cancel", style: TextStyle(fontSize: 58.sp)),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   // Future<String> checkStatus(String urn, String tid) async {
//   //   final body = {"urn": urn, "tid": tid};
//   //   print("Original Request: $body");
//   //   final encryptedData = WorldlineEncryption.encryptRequest(body);

//   //   final response = await http.post(
//   //     Uri.parse('https://lb.mrlpay.com/pcpos4/StatusCheck.php?source=941'),
//   //     headers: {'Content-Type': 'application/json'},
//   //     body: encryptedData,
//   //   );
//   //   final jsonResponse = jsonDecode(response.body);
//   //   final encrypted = jsonResponse['data'];
//   //   final decrypt = WorldlineEncryption.decryptResponse(encrypted);

//   //   final data = jsonDecode(decrypt);
//   //   return data['status'];
//   // }


//   Future<String> checkStatus(String urn, String tid) async {
//     final body = {"urn": urn, "tid": tid};
//     print("Original Request: $body");
//     final encryptedData = WorldlineEncryption.encryptRequest(body);

//     final response = await http.post(
//       Uri.parse('https://bouat.mrlpay.com/pcpos4/StatusCheck.php?source=629'),
//       headers: {'Content-Type': 'application/json'},
//       body: encryptedData,
//     );
//     final jsonResponse = jsonDecode(response.body);
//     final encrypted = jsonResponse['data'];
//     final decrypt = WorldlineEncryption.decryptResponse(encrypted);

//     final data = jsonDecode(decrypt);
//     return data['status']?.toString() ?? '';
//   }

//   // Polls the terminal every 5 seconds until the payment succeeds or fails.
//   // Gives up after 3 minutes so an abandoned payment can't hang the kiosk.
//   // A failed status check (network blip) is retried rather than aborting.
//   Future<String> waitForPaymentStatus(String urn, String tid) async {
//     final deadline = DateTime.now().add(const Duration(minutes: 3));
//     while (DateTime.now().isBefore(deadline)) {
//       try {
//         final status = (await checkStatus(urn, tid)).toLowerCase();
//         print("Status: $status");

//         if (status == "success") return "success";
//         if (status == "failed") return "failed";
//       } catch (e) {
//         debugPrint("Payment status check error: $e");
//       }

//       await Future.delayed(const Duration(seconds: 5));
//     }
//     return "timeout";
//   }

//   // URN of the last terminal transaction, saved with the bill as its transaction id.
//   String? _lastPaymentUrn;

//   // saleTransaction(String? amt, String? mode) async {
//   //   final request = {
//   //     "tid": "3419965A",
//   //     "amount": amt,
//   //     "organization_code": "Retail",
//   //     "invoiceNumber": "",
//   //     "rrn": "",
//   //     "type": mode == "CARD" ? "SALE" : "SALE-UPI",
//   //     "cb_amt": "",
//   //     "app_code": "",
//   //     "tokenisedValue": "",
//   //     "actionId": mode == "CARD" ? "1" : "133",
//   //     "request_urn": "",
//   //   };
//   //   print("Original Request: $request");

//   //   final encryptedData = WorldlineEncryption.encryptRequest(request);

//   //   final response = await http.post(
//   //     Uri.parse(
//   //       'https://lb.mrlpay.com/pcpos4/TransactionRequest.php?source=941',
//   //     ),
//   //     headers: {'Content-Type': 'application/json'},
//   //     body: encryptedData,
//   //   );

//   //   final jsonResponse = jsonDecode(response.body);

//   //   final encrypted = jsonResponse['data'];
//   //   final decrypt = WorldlineEncryption.decryptResponse(encrypted);
//   //   print("decrypt json: $decrypt");
//   //   final data = jsonDecode(decrypt);
//   //   final String urn = data['urn'];
//   //   final String tid = data['tid'];
//   //   return await waitForPaymentStatus(urn, tid);
//   // }

//   // Sends the sale to the Worldline terminal (card prompt or UPI QR on its
//   // screen) and waits for the result: "success", "failed" or "timeout".
//   Future<String> saleTransaction(String? amt, String? mode) async {
//     _lastPaymentUrn = null;
//     final request = {
//       "tid": "2462204U",
//       "amount": amt,
//       "organization_code": "Retail",
//       "invoiceNumber": "",
//       "rrn": "",
//       "type": mode == "CARD" ? "SALE" : "SALE-UPI",
//       "cb_amt": "",
//       "app_code": "",
//       "tokenisedValue": "",
//       "actionId": mode == "CARD" ? "1" : "133",
//       "request_urn": "",
//     };
//     print("Original Request: $request");

//     final encryptedData = WorldlineEncryption.encryptRequest(request);

//     final response = await http.post(
//       Uri.parse(
//         'https://bouat.mrlpay.com/pcpos4/TransactionRequest.php?source=629',
//       ),
//       headers: {'Content-Type': 'application/json'},
//       body: encryptedData,
//     );

//     final jsonResponse = jsonDecode(response.body);

//     final encrypted = jsonResponse['data'];
//     final decrypt = WorldlineEncryption.decryptResponse(encrypted);
//     print("decrypt json: $decrypt");
//     // if (decrypt == null || decrypt.startsWith("Error")) {
//     //   print("Decryption failed: $decrypt");
//     //   isEnabled.value = false;
//     //   Helpers.successToast("Payment failed. Please try again.");
//     //   return;
//     // }
//     final data = jsonDecode(decrypt);
//     final String urn = data['urn'];
//     final String tid = data['tid'];
//     _lastPaymentUrn = urn;
//     return await waitForPaymentStatus(urn, tid);
//   }

//   void showPaymentStatusDialog(String message, {bool isSuccess = false}) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.r),
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               isSuccess ? Icons.check_circle : Icons.error_outline,
//               color: isSuccess ? Colors.green : Colors.red,
//               size: 60.h,
//             ),
//             20.verticalSpace,
//             Text(
//               message,
//               textAlign: TextAlign.center,
//               style: Fontpalette.blackinter45400,
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text("OK", style: Fontpalette.blackinter45400),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget receiptWidgets({
//     String? name,
//     String? add1,
//     String? add2,
//     String? billno,
//     String? date,
//     List<PoojaDetails>? pooja,
//     String? mode,
//     String? total,
//   }) {
//     return ConstrainedBox(
//       constraints: const BoxConstraints(maxWidth: 380),
//       child: Material(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Text(
//                   name ?? "NA",
//                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               Center(
//                 child: Text(
//                   add1 ?? "NA",
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               Center(
//                 child: Text(
//                   add2 ?? "NA",
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               const Divider(thickness: 2),
//               const SizedBox(height: 10),
//               Text(
//                 'Bill No: ${billno ?? "NA"}',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               Text(
//                 'Bill Date: ${date ?? "NA"}',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const Divider(),
//               if (pooja == null || pooja.isEmpty)
//                 SizedBox()
//               else
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     for (var i = 0; i < pooja.length; i++) ...[
//                       Text(
//                         '${i + 1}. ${pooja[i].name ?? "NA"}',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                       Text(
//                         '${pooja[i].diety ?? "NA"}',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                       Text(
//                         '${pooja[i].pooja ?? ""} - ₹ ${pooja[i].rate ?? "NA"}x${pooja[i].qty ?? "NA"}',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                       const Divider(),
//                     ],
//                   ],
//                 ),
//               const Divider(thickness: 2),
//               _buildReceiptRows(
//                 'Mode: ${mode ?? "NA"}',
//                 'Total: ₹ ${total ?? "NA"}',
//                 isBold: true,
//               ),
//               const SizedBox(height: 50),
//               const Center(
//                 child: Text(
//                   'Thank you!',
//                   style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildReceiptRows(
//     String leftText,
//     String rightText, {
//     bool isBold = false,
//   }) {
//     final style = TextStyle(
//       fontSize: 16,
//       fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//     );
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 3,
//             child: Text(
//               leftText,
//               overflow: TextOverflow.ellipsis,
//               style: style,
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Text(
//               rightText,
//               textAlign: TextAlign.right,
//               overflow: TextOverflow.ellipsis,
//               style: style,
//             ),
//           ),
//         ],
//       ),
//     );
//   }


//   // The same product scanned more than once is one receipt line with the
//   // quantities added up. Products match on id and rate (name if no id).
//   List<Map<String, dynamic>> _mergePrintItems(List<PoojaDetails> items) {
//     final merged = <String, Map<String, dynamic>>{};
//     for (final p in items) {
//       final rate = num.tryParse(p.rate?.toString() ?? '') ?? 0;
//       final qty = p.qty ?? 1;
//       final key = "${p.poojaId ?? p.pooja}|$rate";
//       final line = merged.putIfAbsent(key, () => {
//             "pooja": p.pooja ?? '',
//             "qty": 0,
//             "rate": rate,
//           });
//       line["qty"] = (line["qty"] as int) + qty;
//     }
//     for (final line in merged.values) {
//       line["amount"] = (line["qty"] as int) * (line["rate"] as num);
//     }
//     return merged.values.toList();
//   }

//   // paymentMode: 4 = Card, 6 = UPI. transid is the payment terminal's URN.
//   Future<void> _onContinuePressed(
//     HomeProvider home, {
//     int paymentMode = 4,
//     String? transid,
//   }) async {
//   if (isEnabled.value) return;
//   isEnabled.value = true;

//   // 1) Save the bill first. Printing must never block this.
//   bool saved = false;
//   await home.saveBill(
//     transid: transid ?? "BEVCO",
//     paymentMode: paymentMode,
//     onSuccess: () => saved = true,
//     onFailure: () => saved = false,
//   );

//   if (!saved) {
//     // Also covers the offline case, where saveBill returns without any callback.
//     isEnabled.value = false;
//     // The customer has already paid at this point, so keep the payment
//     // reference on screen for staff to reconcile.
//     showPaymentStatusDialog(
//       "Payment received, but the bill could not be saved.\n"
//       "Payment ref: ${transid ?? '-'}\nPlease contact the counter.",
//     );
//     return;
//   }

//   Helpers.successToast(home.saveBillResponse?.message ?? "Bill Saved");

//   // 2) Try to print. Any failure here is non-fatal because the bill is already saved.
//   try {
//     final connected = await PrinterService.connect();
//     if (connected) {
//       final templeData = home.saveBillResponse?.temple;
//       final templeName =
//           widget.lanid != 1 && (templeData?.nameMal?.isNotEmpty ?? false)
//               ? templeData!.nameMal
//               : templeData?.name;

//       final billDate = home.saveBillResponse?.summary?.billDate;
//       final formatted = (billDate != null && billDate.isNotEmpty)
//           ? DateFormat('dd-MM-yyyy HH:mm:ss').format(DateTime.parse(billDate))
//           : DateFormat('dd-MM-yyyy HH:mm:ss').format(DateTime.now());

//       await PrinterService.printReceipt(
//         temple: templeName,
//         templeAddress: templeData?.addressLine1 ?? '',
//         templePlace: templeData?.addressLine2 ?? '',
//         today: formatted,
//         id: home.saveBillResponse?.summary?.id,
//         mode: home.saveBillResponse?.summary?.mode?.toString(),
//         total: home.saveBillResponse?.summary?.total?.toString(),
//         website: templeData?.website ?? '',
//         billImage: home.saveBillResponse?.billimage,
//         items: _mergePrintItems(home.pooja),
//       );
//     } else {
//       Helpers.successToast("Bill saved, but the printer is not connected");
//     }
//   } catch (e, st) {
//     debugPrint("Print error: $e");
//     debugPrintStack(stackTrace: st);
//     Helpers.successToast("Bill saved, but printing failed");
//   }

//   isEnabled.value = false;
//   if (!mounted) return;
//   Navigator.pushAndRemoveUntil(
//     context,
//     MaterialPageRoute(builder: (context) => MyHomePage()),
//     (route) => false,
//   );
// }

//   Future<void> _printReceipts({
//     String? name,
//     String? add1,
//     String? add2,
//     String? billno,
//     String? date,
//     String? mode,
//     String? total,
//     List<PoojaDetails>? pooja,
//   }) async {
//     try {
//       final bytes = generateEscPosCommands(
//         add1: add1,
//         add2: add2,
//         billno: billno,
//         date: date,
//         mode: mode,
//         name: name,
//         pooja: pooja,
//         total: total,
//       );
//     } catch (e, st) {
//       Helpers.successToast("Error while printing: $e");
//       debugPrintStack(stackTrace: st);
//     }
//   }

//   List<int> generateEscPosCommands({
//     String? name,
//     String? add1,
//     String? add2,
//     String? billno,
//     String? date,
//     String? mode,
//     String? total,
//     List<PoojaDetails>? pooja,
//   }) {
//     List<int> bytes = [];

//     // Initialize
//     bytes += [27, 64]; // ESC @

//     // Center align
//     bytes += [27, 97, 1]; // ESC a 1
//     bytes += [29, 33, 0]; // GS ! 0
//     //bold
//     bytes += [27, 69, 1]; // ESC E 1

//     bytes += utf8.encode("$name\n");

//     bytes += utf8.encode("$add1\n");
//     bytes += utf8.encode("$add2\n\n");
//     bytes += [27, 69, 0]; //bold off
//     // Left align
//     bytes += [27, 97, 0]; // ESC a 0

//     bytes += utf8.encode("Bill No: $billno\n");
//     bytes += utf8.encode("Date: $date\n\n");

//     for (int i = 0; i < pooja!.length; i++) {
//       final item = pooja[i];
//       final name = item.name;
//       final price = item.rate;
//       final qty = item.qty;

//       final poojaname = item.pooja;
//       final diety = item.diety;

//       bytes += utf8.encode("${i + 1}. $name\n");
//       bytes += utf8.encode("   $diety\n");
//       bytes += utf8.encode("   $poojaname - Rs $price x$qty\n");
//     }

//     bytes += [27, 97, 2]; // ESC a 2 → Right align
//     bytes += [27, 69, 1]; // ESC E n (bold on)
//     bytes += utf8.encode("\nTotal: Rs $total\n");
//     bytes += utf8.encode("Mode: $mode\n");
//     bytes += [27, 69, 0]; // ESC E n (bold off)
//     bytes += [27, 97, 1]; // ESC a 1 align centre
//     bytes += utf8.encode("\nThank you!\n\n\n");

//     // Cut (if supported)
//     bytes += [29, 86, 66, 0]; // GS V B n

//     return bytes;
//   }

//   // ---------- Qty / line total helpers ----------
//   int _qtyOf(dynamic item) => int.tryParse("${item?.qty}") ?? 1;

//   double _rateOf(dynamic item) => double.tryParse("${item?.rate}") ?? 0;

//   String _money(double v) =>
//       v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Consumer<HomeProvider>(
//         builder: (context, home, child) => Container(
//           color: Colors.white,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: Column(
//                   children: [
//                     25.verticalSpace,
//                     _buildHeader(),
//                     20.verticalSpace,
//                             Expanded(
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(45.r),
//                                   color: Colors.white,
//                                 ),
//                                 child: Column(
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         IconButton(
//                                           onPressed:
//                                               () => Navigator.of(context).pop(),
//                                           icon: Icon(
//                                             Icons.arrow_back_rounded,
//                                             size: 80.w,
//                                           ),
//                                         ),
//                                         Text(
//                                           "Bill details",
//                                           style: Fontpalette.blackinter50400,
//                                         ),
//                                         IconButton(
//                                           onPressed:
//                                               () => Navigator.of(context).pop(),
//                                           icon: Icon(
//                                             color: Colors.white,
//                                             Icons.arrow_back_rounded,
//                                             size: 70.w,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     10.verticalSpace,
//                                     Container(
//                                       height: 2.h,
//                                       width: double.infinity,
//                                       color: HexColor("#D97000"),
//                                     ),
//                                     20.verticalSpace,
//                                     Expanded(
//                                       child: ListView.separated(
//                                         separatorBuilder:
//                                             (context, index) =>
//                                                 10.verticalSpace,
//                                         itemCount:
//                                             home
//                                                 .previewBillResponse
//                                                 ?.data
//                                                 ?.poojaDetails
//                                                 ?.length ??
//                                             0,
//                                         itemBuilder: (context, index) {
//                                           final item =
//                                               home
//                                                   .previewBillResponse
//                                                   ?.data
//                                                   ?.poojaDetails![index];
//                                           // The preview API doesn't echo the product
//                                           // name in the selected language, so fall back
//                                           // to the locally-tracked localized name.
//                                           final localPoojaName =
//                                               index < home.pooja.length
//                                                   ? home.pooja[index].pooja
//                                                   : null;
//                                           final productName =
//                                               "${localPoojaName ?? item?.pooja ?? ''}";

//                                           // Placeholder names (Kiosk User / BEVCO)
//                                           // are not real names - don't show them.
//                                           final rawDisplayName =
//                                               (index < home.pooja.length
//                                                   ? home.pooja[index].name
//                                                   : null) ??
//                                               item?.name;
//                                           final displayName =
//                                               _placeholderNames.contains(
//                                                     rawDisplayName,
//                                                   )
//                                                   ? ""
//                                                   : (rawDisplayName ?? "");

//                                           final qty = _qtyOf(item);
//                                           final rate = _rateOf(item);
//                                           final lineTotal = rate * qty;

//                                           return Container(
//                                             decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(16.r),
//                                               border: Border.all(
//                                                 color: HexColor("#AD9999"),
//                                               ),
//                                             ),
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 // ---- Product name + Qty badge + Remove ----
//                                                 Row(
//                                                   children: [
//                                                     Expanded(
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text(
//                                                             productName,
//                                                             style:
//                                                                 Fontpalette
//                                                                     .black45600,
//                                                           ),
//                                                           if (displayName
//                                                               .isNotEmpty)
//                                                             Text(
//                                                               displayName,
//                                                               style:
//                                                                   Fontpalette
//                                                                       .black38500,
//                                                             ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     10.horizontalSpace,
//                                                     // Qty badge
//                                                     Container(
//                                                       decoration: BoxDecoration(
//                                                         color: HexColor(
//                                                           "#FDEFD3",
//                                                         ),
//                                                         borderRadius:
//                                                             BorderRadius.circular(
//                                                               20.r,
//                                                             ),
//                                                       ),
//                                                       child: Text(
//                                                         "Qty: $qty",
//                                                         style:
//                                                             Fontpalette
//                                                                 .black45600,
//                                                       ).symmetricPadding(
//                                                         vertical: 5.h,
//                                                         horizontal: 25.w,
//                                                       ),
//                                                     ),
//                                                     20.horizontalSpace,
//                                                     // The Coconut line is always added
//                                                     // together with its Muttarukkal line
//                                                     // and removed with it, so it doesn't
//                                                     // get its own button.
//                                                     if (item?.poojaId ==
//                                                         HomeProvider
//                                                             .coconutPoojaId)
//                                                       SizedBox()
//                                                     else
//                                                       InkWell(
//                                                         onTap: () async {
//                                                           final isMuttarukkal =
//                                                               item?.poojaId ==
//                                                               HomeProvider
//                                                                   .muttarukkalPoojaId;
//                                                           if (isMuttarukkal) {
//                                                             await home.removeMuttarukkalGroup(
//                                                               val: Navigator.of(
//                                                                 context,
//                                                               ),
//                                                               index: index,
//                                                             );
//                                                           } else {
//                                                             await home.removePooja(
//                                                               val: Navigator.of(
//                                                                 context,
//                                                               ),
//                                                               index: index,
//                                                             );
//                                                           }
//                                                         },
//                                                         child: Container(
//                                                           decoration: BoxDecoration(
//                                                             borderRadius:
//                                                                 BorderRadius.circular(
//                                                                   20.r,
//                                                                 ),
//                                                             color: Color(0xFFD71920)
//                                                                 // const Color.fromARGB(
//                                                                 //   255,
//                                                                 //   238,
//                                                                 //   102,
//                                                                 //   23,
//                                                                 // ),
//                                                           ),
//                                                           child:
//                                                               home.poojaremoveloader ==
//                                                                       LoaderState
//                                                                           .loading
//                                                                   ? CircularProgressIndicator(
//                                                                     color:
//                                                                         Colors
//                                                                             .white,
//                                                                   ).horizontalPadding(
//                                                                     20.w,
//                                                                   )
//                                                                   : Text(
//                                                                     "Remove",
//                                                                     style:
//                                                                         Fontpalette
//                                                                             .white38500,
//                                                                   ).symmetricPadding(
//                                                                     vertical:
//                                                                         5.h,
//                                                                     horizontal:
//                                                                         20.w,
//                                                                   ),
//                                                         ),
//                                                       ),
//                                                   ],
//                                                 ),
//                                                 20.verticalSpace,
//                                                 Container(
//                                                   height: 1.h,
//                                                   width: double.infinity,
//                                                   color: HexColor("#C9BEBE"),
//                                                 ),
//                                                 // ---- Rate x Qty = Line total ----
//                                                 Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceBetween,
//                                                   children: [
//                                                     Text(
//                                                       "₹ ${_money(rate)}  x  $qty",
//                                                       style:
//                                                           Fontpalette
//                                                               .black45600,
//                                                     ),
//                                                     Text(
//                                                       "₹ ${_money(lineTotal)}",
//                                                       style:
//                                                           Fontpalette
//                                                               .black45600,
//                                                     ),
//                                                   ],
//                                                 ).verticalPadding(7.h),
//                                               ],
//                                             ).symmetricPadding(
//                                               vertical: 15.h,
//                                               horizontal: 60.w,
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   ],
//                                 ).horizontalPadding(60.w).verticalPadding(20.h),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Column(
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Total Amount",
//                                     style: Fontpalette.blackinter50400,
//                                   ),
//                                   Text(
//                                     "₹ ${home.grossamount?.toStringAsFixed(0)}",
//                                     style: Fontpalette.black60700,
//                                   ),
//                                 ],
//                               ),
//                               ValueListenableBuilder<bool>(
//                                 valueListenable: isEnabled,
//                                 builder:
//                                     (context, value, child) => InkWell(
//                                       // onTap: () async {
//                                       //   isEnabled.value = true;
//                                       //   String? selectedPaymentMode =
//                                       //       await selectPaymentMode(context);
//                                       //   print(
//                                       //     "Selected Payment Mode: $selectedPaymentMode",
//                                       //   );
//                                       //   if (selectedPaymentMode == null) {
//                                       //     isEnabled.value = false;
//                                       //     return;
//                                       //   }
//                                       //   showWaitingDialog();
//                                       //   final paymentStatus =
//                                       //       await saleTransaction(
//                                       //         home.grossamount?.toStringAsFixed(
//                                       //           2,
//                                       //         ),
//                                       //         selectedPaymentMode,
//                                       //       );
//                                       //   Navigator.pop(context); // Dismiss the waiting dialog

//                                       //   bool connected =
//                                       //       await PrinterService.connect();
//                                       //   print(
//                                       //     "Payment Status..button: $paymentStatus",
//                                       //   );
//                                       //   if (paymentStatus == "timeout") {
//                                       //     isEnabled.value = false;
//                                       //     Helpers.successToast(
//                                       //       "Payment timed out. Please try again.",
//                                       //     );
//                                       //     return;
//                                       //   }
//                                       //   if (paymentStatus == "success") {
//                                       //     await home.saveBill(
//                                       //       transid: "test",
//                                       //       paymentMode:
//                                       //           selectedPaymentMode == "CARD"
//                                       //               ? 4
//                                       //               : 6,
//                                       //       onSuccess: () async {
//                                       //         Helpers.successToast(
//                                       //           home
//                                       //                   .saveBillResponse
//                                       //                   ?.message ??
//                                       //               'Bill Saved',
//                                       //         );
//                                       //         DateTime parsedDate =
//                                       //             DateTime.parse(
//                                       //               home
//                                       //                       .saveBillResponse
//                                       //                       ?.summary
//                                       //                       ?.billDate ??
//                                       //                   '',
//                                       //             );

//                                       //         // Format: dd-MM-yyyy HH:mm:ss
//                                       //         String formatted = DateFormat(
//                                       //           'dd-MM-yyyy HH:mm:ss',
//                                       //         ).format(parsedDate);
//                                       //         if (connected) {
//                                       //           final templeData =
//                                       //               home
//                                       //                   .saveBillResponse
//                                       //                   ?.temple;
//                                       //           // Malayalam selected (lanid != 1) and a
//                                       //           // translated name is available — otherwise
//                                       //           // fall back to the English name.
//                                       //           final templeName =
//                                       //               widget.lanid != 1 &&
//                                       //                       (templeData
//                                       //                               ?.nameMal
//                                       //                               ?.isNotEmpty ??
//                                       //                           false)
//                                       //                   ? templeData!.nameMal
//                                       //                   : templeData?.name;
//                                       //           await PrinterService.printReceipt(
//                                       //             temple: templeName,
//                                       //             templeAddress:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.temple
//                                       //                     ?.addressLine1 ??
//                                       //                 '',
//                                       //             templePlace:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.temple
//                                       //                     ?.addressLine2 ??
//                                       //                 '',
//                                       //             today: formatted,
//                                       //             id:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.summary
//                                       //                     ?.id,
//                                       //             mode:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.summary
//                                       //                     ?.mode
//                                       //                     .toString(),
//                                       //             total:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.summary
//                                       //                     ?.total
//                                       //                     .toString(),
//                                       //             website:
//                                       //                 home
//                                       //                     .saveBillResponse
//                                       //                     ?.temple
//                                       //                     ?.website ??
//                                       //                 '',
//                                       //             items:
//                                       //                 home
//                                       //                     .pooja
//                                       //                     .asMap()
//                                       //                     .entries
//                                       //                     .map(
//                                       //                       (entry) => {
//                                       //                         "personId":
//                                       //                             entry.key +
//                                       //                             1, // index
//                                       //                         "personName":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .name,
//                                       //                         "deity":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .diety,
//                                       //                         "star":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .star,
//                                       //                         "pooja":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .pooja,
//                                       //                         "qty":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .qty,
//                                       //                         "rate":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .rate,
//                                       //                         "date":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .date,
//                                       //                         "address":
//                                       //                             entry
//                                       //                                 .value
//                                       //                                 .address,
//                                       //                       },
//                                       //                     )
//                                       //                     .toList(),
//                                       //           );
//                                       //           isEnabled.value = false;
//                                       //           Navigator.pushAndRemoveUntil(
//                                       //             context,
//                                       //             MaterialPageRoute(
//                                       //               builder:
//                                       //                   (context) =>
//                                       //                       MyHomePage(),
//                                       //             ),
//                                       //             (route) => false,
//                                       //           );
//                                       //         } else {
//                                       //           Helpers.successToast(
//                                       //             "Failed to connect to printer. Bill saved but printing failed.",
//                                       //           );
//                                       //           isEnabled.value = false;
//                                       //           Navigator.pushAndRemoveUntil(
//                                       //             context,
//                                       //             MaterialPageRoute(
//                                       //               builder:
//                                       //                   (context) =>
//                                       //                       MyHomePage(),
//                                       //             ),
//                                       //             (route) => false,
//                                       //           );
//                                       //         }
//                                       //       },
//                                       //       onFailure: () async {
//                                       //         isEnabled.value = false;
//                                       //       },
//                                       //     );
//                                       //   } else {
//                                       //     isEnabled.value = false;
//                                       //     showPaymentStatusDialog(
//                                       //       "Payment failed",
//                                       //     );
//                                       //   }
//                                       // },


//                                       onTap: () async {
//                                         if (isEnabled.value) return;

//                                         final mode = await selectPaymentMode(context);
//                                         if (mode == null || !mounted) return;

//                                         // 1) Take payment on the Worldline terminal (card prompt or UPI QR).
//                                         isEnabled.value = true;
//                                         showWaitingDialog();
//                                         String paymentStatus;
//                                         try {
//                                           paymentStatus = await saleTransaction(
//                                             home.grossamount?.toStringAsFixed(2),
//                                             mode,
//                                           );
//                                         } catch (e, st) {
//                                           debugPrint("Payment error: $e");
//                                           debugPrintStack(stackTrace: st);
//                                           paymentStatus = "error";
//                                         }
//                                         if (!mounted) return;
//                                         Navigator.pop(context); // Dismiss the waiting dialog
//                                         isEnabled.value = false;

//                                         if (paymentStatus != "success") {
//                                           showPaymentStatusDialog(
//                                             paymentStatus == "timeout"
//                                                 ? "Payment timed out. Please try again."
//                                                 : "Payment failed. Please try again.",
//                                           );
//                                           return;
//                                         }

//                                         // 2) Paid: save the bill with the payment reference, then print.
//                                         await _onContinuePressed(
//                                           home,
//                                           paymentMode: mode == "UPI" ? 6 : 4,
//                                           transid: _lastPaymentUrn,
//                                         );
//                                       },
                                      
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(
//                                             27.r,
//                                           ),
//                                           color: Color(0xFFD71920),
//                                         ),
//                                         child:
//                                             isEnabled.value == true
//                                                 ? CircularProgressIndicator(
//                                                   color: Colors.white,
//                                                 ).horizontalPadding(20.w)
//                                                 : Text(
//                                                   "Continue",
//                                                   style: Fontpalette.white50700,
//                                                 ).symmetricPadding(
//                                                   vertical: 18.h,
//                                                   horizontal: 150.w,
//                                                 ),
//                                       ),
//                                     ),
//                               ),
//                             ],
//                           ),
//                           20.verticalSpace,
//                         ],
//                       ).horizontalPadding(100.w),
//                     ],
//                   ).horizontalPadding(90.w).topPadding(40.h).bottomPadding(5.h),
        
//               ),
//             ),
//     );
//   }


//   // ---------------- HEADER ----------------
//   Widget _buildHeader() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 60.w, vertical: 15.h),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(30.r),
//         border: Border.all(color: Colors.black),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "BEVCO",
//                 style: TextStyle(
//                   color: Color(0xFFD71920),
//                   fontSize: 50.sp,
//                   fontWeight: FontWeight.w800,
//                   letterSpacing: 4,
//                 ),
//               ),
//               Text(
//                 "Select your products",
//                 style: TextStyle(color: Colors.black, fontSize: 30.sp),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 70.h,
//             width: 250.w,
//             child: Image.asset(
//               "assets/images/bevco_logo.png",
//               fit: BoxFit.contain,
//               errorBuilder: (_, __, ___) => const SizedBox(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void showWaitingDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.r),
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             CircularProgressIndicator(color: HexColor("#EC5002")),
//             20.verticalSpace,
//             Text(
//               "Waiting for payment...",
//               textAlign: TextAlign.center,
//               style: Fontpalette.blackinter45400,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
