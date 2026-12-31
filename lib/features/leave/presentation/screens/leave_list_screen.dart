import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/app/url.dart';
import 'package:hrxpertprodesign/core/services/network_caller.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/circular_progress_indicator.dart';
// import 'package:hrxpertprodesign/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';
import 'package:hrxpertprodesign/features/leave/data/models/leave_balance_model.dart';
import 'package:hrxpertprodesign/features/leave/data/models/leave_history_model.dart';
import 'package:hrxpertprodesign/features/leave/presentation/screens/leave_entry_screen.dart';
import 'package:hrxpertprodesign/features/leave/presentation/screens/leave_update.dart';
import 'package:intl/intl.dart';

// class LeaveInfoScreen extends StatefulWidget {
//   const LeaveInfoScreen({super.key});

//   @override
//   State<LeaveInfoScreen> createState() => _LeaveInfoScreenState();
// }

// class _LeaveInfoScreenState extends State<LeaveInfoScreen> {
//   final List<LeaveHistoryModel> _leaveHistoryList = [];
//   final List<LeaveBalance> _leaveBalanceList = [];

//   bool inprogrssleavehistroy = false;
//   bool inprogrssleavebalance = false;
//   bool deleteleaveinprogresss = false;

//   // get api leave balance
//   Future<void> _getapiLeaveBalance() async {
//     inprogrssleavebalance = true;
//     setState(() {});

//     ApiResponse response = await NetworkCaller.getRequest(
//       url: Urls.leaveBalanceUrl,
//       token: AuthController.accessToken,
//     );
//     if (!mounted) return;
//     if (response.isSuccess) {
//       final leavebalancedata = response.responseData;
//       for (Map<String, dynamic> leavebalancejson
//           in leavebalancedata['data']['leaves']) {
//         final leavebalancemodelall = LeaveBalance.fromJson(leavebalancejson);

//         _leaveBalanceList.add(leavebalancemodelall);
//       }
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
//     if (mounted) {
//       inprogrssleavebalance = false;
//       setState(() {});
//     }
//   }

//   // get api leave history
//   Future<void> _getapiLeavehistory() async {
//     inprogrssleavehistroy = true;
//     setState(() {});

//     ApiResponse response = await NetworkCaller.getRequest(
//       url: Urls.leaveHistoryUrl,
//       token: AuthController.accessToken,
//     );
//     if (!mounted) return;
//     if (response.isSuccess) {
//       final leavehistorydata = response.responseData;

//       for (Map<String, dynamic> leavehistryjson
//           in leavehistorydata['data']['leaves']) {
//         final leavehistroymodelall = LeaveHistoryModel.fromJson(
//           leavehistryjson,
//         );

//         _leaveHistoryList.add(leavehistroymodelall);
//       }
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
//     if (mounted) {
//       inprogrssleavehistroy = false;
//       setState(() {});
//     }
//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     _getapiLeaveBalance();
//     _getapiLeavehistory();

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.offAll(() => BottomNavControllerScreen());
//           },
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//         ),
//         centerTitle: true,
//         title: Text(
//           "Leave Info",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
//         ),
//       ),
//       body: ScreenBackground(
//         child: RefreshIndicator(
//           onRefresh: () async {
//             _leaveBalanceList.clear();
//             _leaveHistoryList.clear();
//             await Future.wait([_getapiLeaveBalance(), _getapiLeavehistory()]);
//           },
//           child: Padding(
//             padding: const EdgeInsets.only(left: 10, right: 10),
//             child: Column(
//               children: [
//                 SizedBox(height: 15),
//                 GestureDetector(
//                   onTap: () async {
//                     Get.to(() => LeaveRequestScreen());
//                   },
//                   child: Container(
//                     height: 40,
//                     width: 110,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           spreadRadius: 2, // How far the shadow spreads
//                           blurRadius: 4, // How soft the shadow looks
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),

//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(11),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "Leave Request",
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 30),

//                 ///////////////////////////////////////////////////////////////////////
//                 Text(
//                   "Leave Balance",
//                   style: TextStyle(
//                     fontSize: 18,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 SizedBox(height: 10),

//                 // Clean, Professional Combined Table
//                 Expanded(
//                   child: SingleChildScrollView(
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Table(
//                         columnWidths: const {
//                           0: FlexColumnWidth(1.6), // Type
//                           1: FlexColumnWidth(1.2), // Allotment
//                           2: FlexColumnWidth(1.0), // Taken
//                           3: FlexColumnWidth(1.0), // Balance
//                         },
//                         // Modern lightweight borders instead of heavy black dividers
//                         border: TableBorder.all(
//                           color: Colors.grey.shade200,
//                           width: 1,
//                         ),
//                         children: [
//                           // Header
//                           TableRow(
//                             decoration: const BoxDecoration(
//                               color: Color(
//                                 0xFFF4F6F9,
//                               ), // Subtle grey professional background
//                             ),
//                             children: [
//                               _buildHeaderCell("Type"),
//                               _buildHeaderCell("Allotment"),
//                               _buildHeaderCell("Taken"),
//                               _buildHeaderCell("Balance"),
//                             ],
//                           ),

//                           ...List.generate(_leaveBalanceList.length, (index) {
//                             final item = _leaveBalanceList[index];
//                             // Zebra striping effect for excellent data scannability
//                             final isEven = index % 2 == 0;

//                             return TableRow(
//                               decoration: BoxDecoration(
//                                 color: isEven
//                                     ? Colors.white
//                                     : Colors.grey.shade50,
//                               ),
//                               children: [
//                                 // _buildDataCell(
//                                 //   Text(
//                                 //     '${index + 1}',
//                                 //     style: const TextStyle(fontSize: 10),
//                                 //   ),
//                                 // ),
//                                 _buildDataCell(
//                                   Text(
//                                     item.leaveType.toString(),
//                                     style: const TextStyle(fontSize: 10),
//                                   ),
//                                 ),
//                                 _buildDataCell(
//                                   Text(
//                                     item.allotment.toString(),
//                                     style: const TextStyle(fontSize: 10),
//                                   ),
//                                 ),

//                                 _buildDataCell(
//                                   Text(
//                                     item.taken.toString(),
//                                     style: const TextStyle(fontSize: 10),
//                                   ),
//                                 ),
//                                 _buildDataCell(
//                                   Text(
//                                     item.remaining.toString(),
//                                     style: const TextStyle(fontSize: 10),
//                                   ),
//                                 ),
//                               ],
//                             );
//                           }),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),

//                 ///////////////////////////////////   Leave history   ////////////////////////////////////////////////
//                 Text(
//                   "Leave History",
//                   style: TextStyle(
//                     fontSize: 18,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 SizedBox(height: 10),

//                 // Clean, Professional Combined Table
//                 Expanded(
//                   child: SingleChildScrollView(
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Table(
//                         columnWidths: const {
//                           0: FlexColumnWidth(1.4), // Type
//                           1: FlexColumnWidth(1.4), // Date Range
//                           2: FlexColumnWidth(0.6), // Days
//                           3: FlexColumnWidth(0.8), // Status
//                           4: FlexColumnWidth(1.0), // Action
//                         },
//                         // Modern lightweight borders instead of heavy black dividers
//                         border: TableBorder.all(
//                           color: Colors.grey.shade200,
//                           width: 1,
//                         ),
//                         children: [
//                           // Header
//                           TableRow(
//                             decoration: const BoxDecoration(
//                               color: Color(
//                                 0xFFF4F6F9,
//                               ), // Subtle grey professional background
//                             ),
//                             children: [
//                               _buildHeaderCell("Type"),
//                               _buildHeaderCell("Date Range"),
//                               _buildHeaderCell("Days"),
//                               _buildHeaderCell("Status"),
//                               _buildHeaderCell("Action"),
//                             ],
//                           ),

//                           ...List.generate(_leaveHistoryList.length, (index) {
//                             final item = _leaveHistoryList[index];
//                             // Zebra striping effect for excellent data scannability
//                             final isEven = index % 2 == 0;

//                             return TableRow(
//                               decoration: BoxDecoration(
//                                 color: isEven
//                                     ? Colors.white
//                                     : Colors.grey.shade50,
//                               ),
//                               children: [
//                                 _buildDataCell(
//                                   Text(
//                                     item.leavetype.toString(),
//                                     style: const TextStyle(fontSize: 10),
//                                   ),
//                                 ),
//                                 _buildDataCell(
//                                   alignment: Alignment.center,
//                                   Text(
//                                     formatDateRange(item.dateRange),
//                                     style: const TextStyle(fontSize: 10),
//                                   ),
//                                 ),

//                                 _buildDataCell(
//                                   Text(
//                                     item.totalDays.toString(),
//                                     style: const TextStyle(fontSize: 10),
//                                   ),
//                                 ),
//                                 _buildDataCell(
//                                   Text(
//                                     item.StatusText,
//                                     style: const TextStyle(fontSize: 10),
//                                   ),
//                                 ),

//                                 _buildDataCell(
//                                   item.StatusText != "Approved"
//                                       ? Center(
//                                           child: Row(
//                                             children: [
//                                               GestureDetector(
//                                                 onTap: () {
//                                                   Get.to(
//                                                     () => LeaveUpdateScreen(
//                                                       item: item,
//                                                       isReadOnly: false,
//                                                     ),
//                                                   );
//                                                 },
//                                                 child: Icon(
//                                                   Icons.edit,
//                                                   size: 20,
//                                                   color: Colors.green,
//                                                 ),
//                                               ),
//                                               SizedBox(width: 5),

//                                               GestureDetector(
//                                                 onTap: () async {
//                                                   // 1️⃣ Show confirmation dialog
//                                                   bool?
//                                                   confirm = await showDialog<bool>(
//                                                     context: context,
//                                                     builder: (context) => AlertDialog(
//                                                       title: Text(
//                                                         "Confirm deletion?",
//                                                       ),
//                                                       content: Text(
//                                                         "Are you sure you want to delete this?",
//                                                       ),
//                                                       actions: [
//                                                         TextButton(
//                                                           onPressed: () =>
//                                                               Get.back(
//                                                                 result: false,
//                                                               ), // No
//                                                           child: Text(
//                                                             "No",
//                                                             style: TextStyle(
//                                                               color: Colors.red,
//                                                               fontSize: 22,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         TextButton(
//                                                           onPressed: () =>
//                                                               Get.back(
//                                                                 result: true,
//                                                               ), // Yes
//                                                           child: Text(
//                                                             "Yes",
//                                                             style: TextStyle(
//                                                               fontSize: 18,
//                                                               color: Color(
//                                                                 0xFF8F66DC,
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   );

//                                                   // 2️⃣ If user pressed No or dismissed dialog, return
//                                                   if (confirm != true) return;

//                                                   await _leaveDelete(
//                                                     item.id.toString(),
//                                                   );
//                                                 },

//                                                 child: Icon(
//                                                   Icons.delete,
//                                                   size: 20,
//                                                   color: Colors.red,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         )
//                                       : Center(
//                                           child: GestureDetector(
//                                             onTap: () => Get.to(
//                                               () => LeaveUpdateScreen(
//                                                 item: item,
//                                                 isReadOnly: true,
//                                               ),
//                                             ),
//                                             child: Icon(
//                                               Icons.visibility,
//                                               color: Colors.blue,
//                                               size: 20.0,
//                                               semanticLabel:
//                                                   'View content', // For accessibility/screen readers
//                                             ),
//                                           ),
//                                         ),
//                                 ),
//                               ],
//                             );
//                           }),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _leaveDelete(String id) async {
//     deleteleaveinprogresss = true;
//     setState(() {});

//     ApiResponse response = await NetworkCaller.postRequest(
//       url: Urls.deleteleaveRequestUrl(id),
//       token: AuthController.accessToken,
//     );

//     if (response.isSuccess && response.responseData["success"] == true) {
//       setState(() {
//         _leaveHistoryList.removeWhere((e) => e.id.toString() == id);
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           duration: const Duration(seconds: 2),
//           backgroundColor: Color(0xFF00A8AA),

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

//     deleteleaveinprogresss = false;
//     setState(() {});
//   }

//   String formatDateRange(String dateRange) {
//     try {
//       // split by " To "
//       List<String> dates = dateRange.split(" To ");
//       if (dates.length != 2) return dateRange;

//       final DateTime start = DateTime.parse(dates[0]);
//       final DateTime end = DateTime.parse(dates[1]);

//       String formattedStart = DateFormat('dd-MM-yy').format(start);
//       String formattedEnd = DateFormat('dd-MM-yy').format(end);

//       return "$formattedStart - $formattedEnd";
//     } catch (e) {
//       return dateRange; // parse fail হলে original string return
//     }
//   }

//   /// তারিখ + সময়: dd--MM--yyyy hh:mm a
//   String formatDateTime(String dateString) {
//     try {
//       final DateTime date = DateTime.parse(dateString);
//       return DateFormat('dd--MM--yy').format(date);
//     } catch (e) {
//       return dateString;
//     }
//   }

//   // 2 table
//   Widget _buildHeaderCell(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
//       child: Text(
//         text,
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

class LeaveInfoScreen extends StatefulWidget {
  const LeaveInfoScreen({super.key});

  @override
  State<LeaveInfoScreen> createState() => _LeaveInfoScreenState();
}

class _LeaveInfoScreenState extends State<LeaveInfoScreen> {
  static const Color _purple = Colors.blue;

  final List<LeaveHistoryModel> _leaveHistoryList = [];
  final List<LeaveBalance> _leaveBalanceList = [];

  bool inprogrssleavehistroy = false;
  bool inprogrssleavebalance = false;
  bool deleteleaveinprogresss = false;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    await Future.wait([_getapiLeaveBalance(), _getapiLeavehistory()]);
  }

  // get api leave balance
  Future<void> _getapiLeaveBalance() async {
    setState(() => inprogrssleavebalance = true);

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.leaveBalanceUrl,
      token: AuthController.accessToken,
    );
    if (!mounted) return;

    if (response.isSuccess) {
      _leaveBalanceList.clear();
      for (Map<String, dynamic> json
          in response.responseData['data']['leaves']) {
        _leaveBalanceList.add(LeaveBalance.fromJson(json));
      }
    } else {
      _showMessage(response.errorMessage, Colors.red);
    }
    setState(() => inprogrssleavebalance = false);
  }

  // get api leave history
  Future<void> _getapiLeavehistory() async {
    setState(() => inprogrssleavehistroy = true);

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.leaveHistoryUrl,
      token: AuthController.accessToken,
    );
    if (!mounted) return;

    if (response.isSuccess) {
      _leaveHistoryList.clear();
      for (Map<String, dynamic> json
          in response.responseData['data']['leaves']) {
        _leaveHistoryList.add(LeaveHistoryModel.fromJson(json));
      }
    } else {
      _showMessage(response.errorMessage, Colors.red);
    }
    setState(() => inprogrssleavehistroy = false);
  }

  Future<void> _leaveDelete(String id) async {
    if (deleteleaveinprogresss) return;
    setState(() => deleteleaveinprogresss = true);

    ApiResponse response = await NetworkCaller.postRequest(
      url: Urls.deleteleaveRequestUrl(id),
      token: AuthController.accessToken,
    );
    if (!mounted) return;

    final success =
        response.isSuccess && response.responseData["success"] == true;

    if (success) {
      _leaveHistoryList.removeWhere((e) => e.id.toString() == id);
      _showMessage(
        response.responseData["message"]?.toString() ??
            "Leave deleted successfully",
        const Color(0xFF00A8AA),
      );
    } else {
      _showMessage(response.errorMessage, Colors.red);
    }

    setState(() => deleteleaveinprogresss = false);
    if (success) _getapiLeaveBalance();
  }

  void _showMessage(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        backgroundColor: color,
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.offAll(() => BottomNavControllerScreen()),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
        centerTitle: true,
        title: const Text(
          "Leave Info",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: RefreshIndicator(
          onRefresh: _loadAll,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 15, 12, 12),
            child: Column(
              children: [
                _buildRequestButton(),
                const SizedBox(height: 20),

                _buildSectionTitle(
                  Icons.account_balance_wallet_rounded,
                  "Leave Balance",
                ),
                const SizedBox(height: 10),
                Expanded(child: _buildBalanceTable()),

                const SizedBox(height: 20),

                _buildSectionTitle(Icons.history_rounded, "Leave History"),
                const SizedBox(height: 10),
                Expanded(child: _buildHistoryTable()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRequestButton() {
    return ElevatedButton.icon(
      onPressed: () async {
        await Get.to(() => LeaveRequestScreen());
        if (mounted) _loadAll();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: _purple,
        foregroundColor: Colors.white,
        elevation: 3,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: const Icon(Icons.add_rounded, size: 20),
      label: const Text(
        "Leave Request",
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildSectionTitle(IconData icon, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: _purple),
        const SizedBox(width: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceTable() {
    return _buildTableCard(
      isLoading: inprogrssleavebalance,
      columnWidths: const {
        0: FlexColumnWidth(1.6), // Type
        1: FlexColumnWidth(1.2), // Allotment
        2: FlexColumnWidth(1.0), // Taken
        3: FlexColumnWidth(1.0), // Balance
      },
      headers: const ["Type", "Allotment", "Taken", "Balance"],
      rows: List.generate(_leaveBalanceList.length, (index) {
        final item = _leaveBalanceList[index];

        return TableRow(
          decoration: _rowDecoration(index),
          children: [
            _buildDataCell(_buildText(item.leaveType.toString(), bold: true)),
            _buildDataCell(_buildText(item.allotment.toString())),
            _buildDataCell(_buildText(item.taken.toString())),
            _buildDataCell(
              _buildText(item.remaining.toString(), bold: true, color: _purple),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildHistoryTable() {
    return _buildTableCard(
      isLoading: inprogrssleavehistroy,
      columnWidths: const {
        0: FlexColumnWidth(1.2), // Type
        1: FlexColumnWidth(1.4), // Date Range
        2: FlexColumnWidth(0.7), // Days
        3: FlexColumnWidth(1.1), // Status
        4: FlexColumnWidth(1.0), // Action
      },
      headers: const ["Type", "Date Range", "Days", "Status", "Action"],
      rows: List.generate(_leaveHistoryList.length, (index) {
        final item = _leaveHistoryList[index];

        return TableRow(
          decoration: _rowDecoration(index),
          children: [
            _buildDataCell(_buildText(item.leavetype.toString(), bold: true)),
            _buildDataCell(_buildText(formatDateRange(item.dateRange))),
            _buildDataCell(_buildText(item.totalDays.toString())),
            _buildDataCell(_buildStatusChip(item.StatusText)),
            _buildDataCell(_buildActions(item)),
          ],
        );
      }),
    );
  }

  Widget _buildTableCard({
    required bool isLoading,
    required Map<int, TableColumnWidth> columnWidths,
    required List<String> headers,
    required List<TableRow> rows,
  }) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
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
      ),
      child: Column(
        children: [
          // Header upore fixed thakbe
          Table(
            columnWidths: columnWidths,
            children: [
              TableRow(
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 238, 247, 252),
                ),
                children: headers.map(_buildHeaderCell).toList(),
              ),
            ],
          ),
          Expanded(
            child: isLoading && rows.isEmpty
                ? Center(child: CustomCircularProgressIndicator())
                : SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: rows.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.all(24),
                            child: Center(
                              child: Text(
                                "No data found",
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ),
                          )
                        : Table(
                            columnWidths: columnWidths,
                            defaultVerticalAlignment:
                                TableCellVerticalAlignment.middle,
                            border: TableBorder(
                              horizontalInside: BorderSide(
                                color: Colors.grey.shade200,
                              ),
                              bottom: BorderSide(color: Colors.grey.shade200),
                            ),
                            children: rows,
                          ),
                  ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _rowDecoration(int index) {
    return BoxDecoration(
      color: index.isEven ? Colors.white : Colors.grey.shade50,
    );
  }

  Widget _buildText(
    String text, {
    bool bold = false,
    Color color = Colors.black87,
  }) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 11,
        color: color,
        fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    final MaterialColor color = switch (status.toLowerCase()) {
      "approved" => Colors.green,
      "pending" => Colors.orange,
      "rejected" || "cancelled" || "canceled" => Colors.red,
      _ => Colors.blueGrey,
    };

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.shade50,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          status,
          style: TextStyle(
            fontSize: 10,
            color: color.shade800,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildActions(LeaveHistoryModel item) {
    final approved = item.StatusText == "Approved";

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        children: approved
            ? [
                _buildActionIcon(
                  icon: Icons.visibility_rounded,
                  color: Colors.blue,
                  label: "View",
                  onTap: () => _openLeave(item, isReadOnly: true),
                ),
              ]
            : [
                _buildActionIcon(
                  icon: Icons.edit_rounded,
                  color: Colors.green,
                  label: "Edit",
                  onTap: () => _openLeave(item, isReadOnly: false),
                ),
                const SizedBox(width: 6),
                _buildActionIcon(
                  icon: Icons.delete_rounded,
                  color: Colors.red,
                  label: "Delete",
                  onTap: () => _confirmDelete(item.id.toString()),
                ),
              ],
      ),
    );
  }

  Widget _buildActionIcon({
    required IconData icon,
    required MaterialColor color,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: color.shade50,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16, color: color, semanticLabel: label),
      ),
    );
  }

  Future<void> _openLeave(
    LeaveHistoryModel item, {
    required bool isReadOnly,
  }) async {
    await Get.to(() => LeaveUpdateScreen(item: item, isReadOnly: isReadOnly));
    // Edit kore fire ashle notun data load hobe
    if (mounted && !isReadOnly) _loadAll();
  }

  Future<void> _confirmDelete(String id) async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Confirm deletion?", style: TextStyle(fontSize: 18)),
        content: const Text("Are you sure you want to delete this?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text("No", style: TextStyle(color: Colors.grey.shade700)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text("Yes, Delete"),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) await _leaveDelete(id);
  }

  String formatDateRange(String dateRange) {
    try {
      final dates = dateRange.split(" To ");
      if (dates.length != 2) return dateRange;

      final format = DateFormat('dd-MM-yy');
      return "${format.format(DateTime.parse(dates[0]))}\n"
          "${format.format(DateTime.parse(dates[1]))}";
    } catch (e) {
      return dateRange;
    }
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color.fromARGB(255, 0, 92, 167),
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
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      child: child,
    );
  }
}
