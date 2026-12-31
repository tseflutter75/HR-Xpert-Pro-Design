import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/app/url.dart';
import 'package:hrxpertprodesign/core/services/network_caller.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
// import 'package:hrxpertprodesign/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/customer_bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/visit/data/models/client_type_drop_dwon_model.dart';
import 'package:url_launcher/url_launcher.dart';

// class CustomerListScreen extends StatefulWidget {
//   final int fromTabIndex;
//   const CustomerListScreen({super.key, this.fromTabIndex = 2});

//   @override
//   State<CustomerListScreen> createState() => _CustomerListScreenState();
// }

// class _CustomerListScreenState extends State<CustomerListScreen> {
//   bool inprogresssClient = false;

//   // client get api
//   final List<ClientTypeModel> _clientNameList = [];
//   ClientTypeModel? selectedClient;
//   Future<void> _fetchclintList() async {
//     inprogresssClient = true;
//     setState(() {});
//     ApiResponse response = await NetworkCaller.getRequest(
//       url: Urls.clientfromUrl,
//       token: AuthController.accessToken,
//     );
//     if (!mounted) return;

//     if (response.isSuccess) {
//       final clienttypeData = response.responseData;
//       for (Map<String, dynamic> clienttypeJson in clienttypeData['data']) {
//         final clienttypeModelall = ClientTypeModel.fromJson(clienttypeJson);
//         _clientNameList.add(clienttypeModelall);
//       }
//       setState(() {});
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           duration: const Duration(seconds: 2),
//           backgroundColor: Colors.red,
//           content: Center(
//             child: Text(
//               response.errorMessage,
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//       );
//     }
//     inprogresssClient = false;
//     setState(() {});
//   }

//   // for sms function
//   Future<void> _sendSMS(String phoneNumber) async {
//     final Uri smsLaunchUri = Uri(scheme: 'sms', path: phoneNumber);
//     if (await canLaunchUrl(smsLaunchUri)) {
//       await launchUrl(smsLaunchUri);
//     }
//   }

//   // for call function
//   Future<void> _makeCall(String phoneNumber) async {
//     final Uri callLaunchUri = Uri(scheme: 'tel', path: phoneNumber);
//     if (await canLaunchUrl(callLaunchUri)) {
//       await launchUrl(callLaunchUri);
//     }
//   }

//   // for whatsapp function
//   Future<void> _launchWhatsApp(String phoneNumber) async {
//     String formattedNumber = phoneNumber.startsWith('+88')
//         ? phoneNumber
//         : '+88$phoneNumber';
//     // formate for whatspp
//     var whatsappUrl = "whatsapp://send?phone=$formattedNumber&text";
//     final Uri whatsappUri = Uri.parse(whatsappUrl);

//     if (await canLaunchUrl(whatsappUri)) {
//       await launchUrl(whatsappUri);
//     } else {
//       print("WhatsApp not installed");
//     }
//   }

//   @override
//   void initState() {
//     _fetchclintList();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//         ),
//         title: Text(
//           "Customer List",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
//         ),
//         centerTitle: true,
//       ),
//       body: ScreenBackground(
//         child: Padding(
//           padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
//           child: Column(
//             children: [
//               SizedBox(height: 10),

//               // Clean, Professional Combined Table
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: Table(
//                       columnWidths: const {
//                         0: FlexColumnWidth(0.5), // sl
//                         1: FlexColumnWidth(1.6), // customer
//                         2: FlexColumnWidth(1.3), // contact person
//                         3: FlexColumnWidth(1.2), // mobile
//                         4: FlexColumnWidth(1.4), // action
//                       },
//                       // Modern lightweight borders instead of heavy black dividers
//                       border: TableBorder.all(
//                         color: Colors.grey.shade200,
//                         width: 1,
//                       ),
//                       children: [
//                         // Header
//                         TableRow(
//                           decoration: const BoxDecoration(
//                             color: Color(
//                               0xFFF4F6F9,
//                             ), // Subtle grey professional background
//                           ),
//                           children: [
//                             _buildHeaderCell("SL"),
//                             _buildHeaderCell("Customer"),
//                             _buildHeaderCell("Contact Person"),
//                             _buildHeaderCell("Mobile"),
//                             _buildHeaderCell("Action"),
//                           ],
//                         ),

//                         ...List.generate(_clientNameList.length, (index) {
//                           final item = _clientNameList[index];
//                           // Zebra striping effect for excellent data scannability
//                           final isEven = index % 2 == 0;

//                           return TableRow(
//                             decoration: BoxDecoration(
//                               color: isEven
//                                   ? Colors.white
//                                   : Colors.grey.shade50,
//                             ),
//                             children: [
//                               _buildDataCell(
//                                 Text(
//                                   (index + 1).toString(),

//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               _buildDataCell(
//                                 Text(
//                                   item.name!,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),
//                               _buildDataCell(
//                                 Text(
//                                   item.ownerName!,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),
//                               _buildDataCell(
//                                 Text(
//                                   item.mobileNo!,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               _buildDataCell(
//                                 Row(
//                                   children: [
//                                     InkWell(
//                                       onTap: () => _sendSMS(item.mobileNo!),
//                                       child: Icon(
//                                         Icons.message,
//                                         size: 20,
//                                         color: Colors.blue,
//                                       ),
//                                     ),
//                                     SizedBox(width: 8),
//                                     InkWell(
//                                       onTap: () => _makeCall(item.mobileNo!),
//                                       child: Icon(
//                                         Icons.call,
//                                         size: 20,
//                                         color: Colors.green,
//                                       ),
//                                     ),
//                                     SizedBox(width: 8),

//                                     InkWell(
//                                       onTap: () =>
//                                           _launchWhatsApp(item.mobileNo!),
//                                       child: Image.asset(
//                                         "assets/images/whatsapp.png",
//                                         height: 20,
//                                         width: 20,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           );
//                         }),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           border: Border(
//             top: BorderSide(
//               color: Colors.grey.shade200, // Border color
//               width: 1, // Border thickness
//             ),
//           ),
//         ),
//         child: NavigationBarTheme(
//           data: NavigationBarThemeData(
//             backgroundColor: Colors.white,
//             indicatorColor: Colors.white.withOpacity(0.2),

//             // 🔸 Label text color customization
//             labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
//               Set<WidgetState> states,
//             ) {
//               if (states.contains(WidgetState.selected)) {
//                 return const TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.w500,
//                 );
//               }
//               return const TextStyle(
//                 color: Colors.black,
//                 fontWeight: FontWeight.w400,
//               );
//             }),
//           ),
//           child: NavigationBar(
//             selectedIndex: widget.fromTabIndex,
//             elevation: 10,
//             onDestinationSelected: (index) {
//               Get.offAll(() => BottomNavControllerScreen(initialIndex: index));
//             },
//             destinations: [
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/attendance.png",

//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "Attendance",
//               ),
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/leave.png",

//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "Leave",
//               ),
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/visit.png",

//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "Visit",
//               ),
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/profile.png",

//                   height: 30,
//                   width: 30,
//                 ),

//                 label: "Profile",
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// ---------- COMMON ROW ----------
//   Widget buildInfoRow(
//     String label,
//     String value, {
//     Color valueColor = Colors.black,
//     FontWeight fontWeight = FontWeight.normal,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 120,
//             child: Text(
//               label,
//               style: const TextStyle(fontSize: 14, color: Colors.black87),
//             ),
//           ),
//           const Text(" : ", style: TextStyle(fontWeight: FontWeight.bold)),
//           Expanded(
//             child: Text(
//               value,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: valueColor,
//                 fontWeight: fontWeight,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // 2 table
//   Widget _buildHeaderCell(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
//       child: Text(
//         text,
//         maxLines: 2,
//         textAlign: TextAlign.center,
//         style: const TextStyle(
//           color: Color(0xFF34495E),
//           fontWeight: FontWeight.bold,
//           fontSize: 12,
//         ),
//       ),
//     );
//   }

//   Widget _buildDataCell(
//     Widget child, {
//     Alignment alignment = Alignment.center,
//   }) {
//     return Container(
//       height: 48, // Reduced from 55 to match clean dashboard design standards
//       alignment: alignment,
//       padding: const EdgeInsets.symmetric(horizontal: 4),
//       child: child,
//     );
//   }
// }

class CustomerListScreen extends StatefulWidget {
  final int fromTabIndex;
  const CustomerListScreen({super.key, this.fromTabIndex = 2});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  static const Color _purple = Color(0xFF8F66DC);

  static const Map<int, TableColumnWidth> _columnWidths = {
    0: FlexColumnWidth(0.5), // sl
    1: FlexColumnWidth(1.6), // customer
    2: FlexColumnWidth(1.3), // contact person
    3: FlexColumnWidth(1.3), // mobile
    4: FlexColumnWidth(1.4), // action
  };

  bool inprogresssClient = false;

  // client get api
  final List<ClientTypeModel> _clientNameList = [];

  @override
  void initState() {
    super.initState();
    _fetchclintList();
  }

  Future<void> _fetchclintList() async {
    setState(() => inprogresssClient = true);

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.clientfromUrl,
      token: AuthController.accessToken,
    );
    if (!mounted) return;

    if (response.isSuccess) {
      _clientNameList.clear();
      for (Map<String, dynamic> json in response.responseData['data']) {
        _clientNameList.add(ClientTypeModel.fromJson(json));
      }
    } else {
      _showError(response.errorMessage);
    }
    setState(() => inprogresssClient = false);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
        content: Text(message, textAlign: TextAlign.center),
      ),
    );
  }

  Future<void> _open(Uri uri, String errorMessage) async {
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else if (mounted) {
      _showError(errorMessage);
    }
  }

  // for sms function
  Future<void> _sendSMS(String phoneNumber) =>
      _open(Uri(scheme: 'sms', path: phoneNumber), "SMS app not found");

  // for call function
  Future<void> _makeCall(String phoneNumber) =>
      _open(Uri(scheme: 'tel', path: phoneNumber), "Dialer not found");

  // for whatsapp function
  Future<void> _launchWhatsApp(String phoneNumber) {
    // Space, dash, + baad diye shudhu digit rakha
    var digits = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (!digits.startsWith('88')) digits = '88$digits';

    return _open(
      Uri.parse("whatsapp://send?phone=+$digits&text"),
      "WhatsApp not installed",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
        title: const Text(
          "Customer List",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 16, 10, 10),
          child: Column(
            children: [
              _buildTotalCard(),
              const SizedBox(height: 12),
              Expanded(child: _buildTable()),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: widget.fromTabIndex,
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade200),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0F000000),
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    );
  }

  Widget _buildTotalCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF3EEFC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.groups_rounded, size: 20, color: _purple),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              "Total Customers",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            "${_clientNameList.length}",
            style: const TextStyle(
              fontSize: 20,
              color: _purple,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTable() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: _cardDecoration(),
      child: Column(
        children: [
          // Header upore fixed thakbe
          Table(
            columnWidths: _columnWidths,
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              TableRow(
                decoration: const BoxDecoration(color: Color(0xFFF3EEFC)),
                children: [
                  _buildHeaderCell("SL"),
                  _buildHeaderCell("Customer"),
                  _buildHeaderCell("Contact Person"),
                  _buildHeaderCell("Mobile"),
                  _buildHeaderCell("Action"),
                ],
              ),
            ],
          ),
          Expanded(child: _buildTableBody()),
        ],
      ),
    );
  }

  Widget _buildTableBody() {
    if (inprogresssClient && _clientNameList.isEmpty) {
      return const Center(child: CircularProgressIndicator(color: _purple));
    }

    return RefreshIndicator(
      onRefresh: _fetchclintList,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: _clientNameList.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(30),
                child: Center(
                  child: Text(
                    "No customer found",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ),
              )
            : Table(
                columnWidths: _columnWidths,
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: TableBorder(
                  horizontalInside: BorderSide(color: Colors.grey.shade200),
                  bottom: BorderSide(color: Colors.grey.shade200),
                ),
                children: List.generate(_clientNameList.length, _buildRow),
              ),
      ),
    );
  }

  TableRow _buildRow(int index) {
    final item = _clientNameList[index];
    final String mobile = item.mobileNo ?? "";
    final bool hasMobile = mobile.trim().isNotEmpty;

    return TableRow(
      decoration: BoxDecoration(
        color: index.isEven ? Colors.white : Colors.grey.shade50,
      ),
      children: [
        _buildDataCell(_buildText("${index + 1}")),
        _buildDataCell(_buildText(item.name ?? "-", bold: true)),
        _buildDataCell(_buildText(item.ownerName ?? "-")),
        _buildDataCell(_buildText(hasMobile ? mobile : "-")),
        _buildDataCell(
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                _buildAction(
                  color: Colors.blue,
                  onTap: hasMobile ? () => _sendSMS(mobile) : null,
                  child: const Icon(
                    Icons.message,
                    size: 16,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 5),
                _buildAction(
                  color: Colors.green,
                  onTap: hasMobile ? () => _makeCall(mobile) : null,
                  child: const Icon(Icons.call, size: 16, color: Colors.green),
                ),
                const SizedBox(width: 5),
                _buildAction(
                  color: Colors.teal,
                  onTap: hasMobile ? () => _launchWhatsApp(mobile) : null,
                  child: Image.asset(
                    "assets/images/whatsapp.png",
                    height: 16,
                    width: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAction({
    required MaterialColor color,
    required Widget child,
    required VoidCallback? onTap,
  }) {
    return Opacity(
      opacity: onTap == null ? 0.35 : 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: color.shade50,
            borderRadius: BorderRadius.circular(6),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildText(String text, {bool bold = false}) {
    return Text(
      text,
      textAlign: TextAlign.center,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 10.5,
        color: Colors.black87,
        fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
      child: Text(
        text,
        maxLines: 2,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color(0xFF4C3688),
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _buildDataCell(Widget child) {
    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
      child: child,
    );
  }
}
