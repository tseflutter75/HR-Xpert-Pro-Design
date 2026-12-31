import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/app/url.dart';
import 'package:hrxpertprodesign/core/services/network_caller.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';
import 'package:hrxpertprodesign/features/home/data/models/jobcard_model.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/customer_bottom_nav_controller.dart';
import 'package:intl/intl.dart';

// class JobcardScreen extends StatefulWidget {
//   final int fromTabIndex;

//   const JobcardScreen({super.key, this.fromTabIndex = 0});

//   @override
//   State<JobcardScreen> createState() => _JobcardScreenState();
// }

// class _JobcardScreenState extends State<JobcardScreen> {
//   final TextEditingController _dateController = TextEditingController();
//   final TextEditingController _monthController = TextEditingController();
//   final TextEditingController _yearController = TextEditingController();

//   final List<JobCardModel> _jobcardList = [];

//   JobCardModel? summary;

//   bool inProgressGetJobCard = false;

//   final dayMap = {
//     "Monday": "Mon",
//     "Tuesday": "Tue",
//     "Wednesday": "Wed",
//     "Thursday": "Thu",
//     "Friday": "Fri",
//     "Saturday": "Sat",
//     "Sunday": "Sun",
//   };

//   String _getMonthNumber(String monthName) {
//     Map<String, String> months = {
//       "Jan": "1",
//       "Feb": "2",
//       "Mar": "3",
//       "Apr": "4",
//       "May": "5",
//       "Jun": "6",
//       "Jul": "7",
//       "Aug": "8",
//       "Sep": "9",
//       "Oct": "10",
//       "Nov": "11",
//       "Dec": "12",
//     };
//     return months[monthName] ?? "";
//   }

//   // get api
//   Future<void> _getJobCardList() async {
//     if (!mounted) return;

//     setState(() {
//       inProgressGetJobCard = true;
//       _jobcardList.clear();
//       summary = null;
//     });

//     String selectedYear = _yearController.text.trim();
//     String selectedMonth = _getMonthNumber(_monthController.text.trim());

//     String url = "${Urls.jobcardUrl}?year=$selectedYear&month=$selectedMonth";

//     ApiResponse response = await NetworkCaller.getRequest(
//       url: url,
//       token: AuthController.accessToken,
//     );

//     if (response.isSuccess) {
//       final jobcarddata = response.responseData;

//       if (jobcarddata['summary'] != null) {
//         summary = JobCardModel.fromJson(jobcarddata['summary']);
//       }

//       final List<dynamic> entries = jobcarddata['data'] as List<dynamic>? ?? [];
//       for (Map<String, dynamic> json in entries) {
//         _jobcardList.add(JobCardModel.fromJson(json));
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
//       setState(() {
//         inProgressGetJobCard = false;
//       });
//     }
//   }

//   @override
//   void initState() {
//     _monthController.text = DateFormat('MMM').format(DateTime.now());
//     _yearController.text = DateTime.now().year.toString();
//     _getJobCardList();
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
//           icon: Icon(Icons.arrow_back_ios, color: Colors.black),
//         ),
//         centerTitle: true,

//         title: const Text(
//           "Job Card",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
//         ),
//       ),

//       body: ScreenBackground(
//         child: Padding(
//           padding: const EdgeInsets.only(top: 8, left: 12, right: 12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // User Info Section
//               summary != null
//                   ? Center(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "Name: ",
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w500, // Bold part
//                                   ),
//                                 ),
//                                 TextSpan(
//                                   text: summary!.employeeName,
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400, // Normal part
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "Month: ",
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                                 TextSpan(
//                                   text: summary!.month,
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "Total Days: ",
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                                 TextSpan(
//                                   text: summary!.totalDays.toString(),

//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "Total Late: ",
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                                 TextSpan(
//                                   text: summary!.totalLate.toString(),
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "Total Early Leave: ",
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                                 TextSpan(
//                                   text:
//                                       "${summary!.totalEarly.toString()} Mins.",

//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     )
//                   : Center(child: CustomCircularProgressIndicator()),

//               SizedBox(height: 20),

//               Row(
//                 children: [
//                   Expanded(
//                     child: TextFormField(
//                       controller: _yearController,
//                       readOnly: false,
//                       keyboardType: TextInputType.number,
//                       maxLength: 4,
//                       decoration: InputDecoration(
//                         counterText: "",
//                         labelText: "Year",

//                         filled: true,
//                         fillColor: Colors.white,

//                         contentPadding: EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 10,
//                         ),

//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           borderSide: BorderSide(
//                             color: Colors.grey.shade300,
//                             width: 1.0,
//                           ),
//                         ),

//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           borderSide: BorderSide(
//                             color: Colors.grey.shade300,
//                             width: 1.0,
//                           ),
//                         ),

//                         disabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           borderSide: BorderSide(
//                             color: Colors.grey.shade300,
//                             width: 1.0,
//                           ),
//                         ),

//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),

//                       onChanged: (value) {
//                         if (value.length == 4) {
//                           _getJobCardList();
//                         }
//                       },
//                     ),
//                   ),

//                   SizedBox(width: 20),
//                   Expanded(
//                     child: TextField(
//                       controller: _monthController,
//                       readOnly: true,
//                       decoration: InputDecoration(
//                         labelText: "Month",
//                         suffixIcon: Icon(
//                           Icons.calendar_month,
//                           color: Color(0xFF8F66DC),
//                         ),
//                         filled: true,
//                         fillColor: Colors.white,

//                         contentPadding: EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 10,
//                         ),

//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           borderSide: BorderSide(
//                             color: Colors.grey.shade300,
//                             width: 1.0,
//                           ),
//                         ),

//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           borderSide: BorderSide(
//                             color: Colors.grey.shade300,
//                             width: 1.0,
//                           ),
//                         ),

//                         disabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           borderSide: BorderSide(
//                             color: Colors.grey.shade300,
//                             width: 1.0,
//                           ),
//                         ),

//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       onTap: () async {
//                         // 1-12 পর্যন্ত মাসের লিস্ট
//                         List<String> months = [
//                           "Jan",
//                           "Feb",
//                           "Mar",
//                           "Apr",
//                           "May",
//                           "Jun",
//                           "Jul",
//                           "Aug",
//                           "Sep",
//                           "Oct",
//                           "Nov",
//                           "Dec",
//                         ];

//                         String? pickedMonth = await showDialog<String>(
//                           context: context,
//                           builder: (BuildContext context) {
//                             return SimpleDialog(
//                               title: Text("Select Month"),
//                               children: months.map((month) {
//                                 return SimpleDialogOption(
//                                   onPressed: () {
//                                     Navigator.pop(context, month);
//                                   },
//                                   child: Text(month),
//                                 );
//                               }).toList(),
//                             );
//                           },
//                         );

//                         if (pickedMonth != null) {
//                           _monthController.text = pickedMonth;
//                           _getJobCardList();
//                         }
//                       },
//                     ),
//                   ),
//                 ],
//               ),

//               // search box done
//               SizedBox(height: 16),

//               // Clean, Professional Combined Table
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: Table(
//                       columnWidths: const {
//                         0: FlexColumnWidth(1.0), // Day
//                         1: FlexColumnWidth(1.2), // Date
//                         2: FlexColumnWidth(1.2), // in time
//                         3: FlexColumnWidth(1.2), // out time
//                         4: FlexColumnWidth(0.8), // status
//                         5: FlexColumnWidth(1.4), // source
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
//                             _buildHeaderCell("Day"),
//                             _buildHeaderCell("Date"),
//                             _buildHeaderCell("In-Time"),
//                             _buildHeaderCell("Out-Time"),
//                             _buildHeaderCell("Status"),
//                             _buildHeaderCell("Source"),
//                           ],
//                         ),

//                         ...List.generate(_jobcardList.length, (index) {
//                           final item = _jobcardList[index];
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
//                                   dayMap[item.day] ?? item.day ?? "-",
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),
//                               _buildDataCell(
//                                 Builder(
//                                   builder: (context) {
//                                     final now = DateTime.now();
//                                     final today = DateTime(
//                                       now.year,
//                                       now.month,
//                                       now.day,
//                                     );

//                                     final itemDate = DateTime.parse(
//                                       item.date.toString(),
//                                     );
//                                     final compareDate = DateTime(
//                                       itemDate.year,
//                                       itemDate.month,
//                                       itemDate.day,
//                                     );

//                                     bool isToday = compareDate.isAtSameMomentAs(
//                                       today,
//                                     );

//                                     return Text(
//                                       formatDate(item.date),
//                                       style: TextStyle(
//                                         fontSize: 10,

//                                         color: isToday
//                                             ? Colors.blue
//                                             : Colors.black,
//                                         fontWeight: isToday
//                                             ? FontWeight.bold
//                                             : FontWeight.normal,
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                               _buildDataCell(
//                                 Text(
//                                   item.inTime!,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),
//                               _buildDataCell(
//                                 Text(
//                                   item.outTime!,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               _buildDataCell(
//                                 Text(
//                                   (item.source != null &&
//                                           item.source!.isNotEmpty)
//                                       ? item.status!
//                                       : (item.remarks ?? ''),
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               _buildDataCell(
//                                 Text(
//                                   item.source!,
//                                   style: const TextStyle(fontSize: 10),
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

//       bottomNavigationBar: CustomBottomNavBar(
//         selectedIndex: widget.fromTabIndex,
//       ),
//     );
//   }

//   String formatDate(String? dateStr) {
//     if (dateStr == null || dateStr.isEmpty) return "N/A";
//     try {
//       DateTime inputDate = DateTime.parse(dateStr);
//       return DateFormat('dd-MM-yy').format(inputDate);
//     } catch (e) {
//       return "Invalid Date";
//     }
//   }

//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//     _dateController.dispose();
//     _monthController.dispose();
//     _yearController.dispose();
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
//           fontSize: 11,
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
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
// TODO: apnar purono file er project import gulo ekhane boshan

class JobcardScreen extends StatefulWidget {
  final int fromTabIndex;

  const JobcardScreen({super.key, this.fromTabIndex = 0});

  @override
  State<JobcardScreen> createState() => _JobcardScreenState();
}

class _JobcardScreenState extends State<JobcardScreen> {
  static const Color _purple = Color(0xFF8F66DC);

  static const List<String> _months = [
    "Jan", "Feb", "Mar", "Apr", "May", "Jun", //
    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
  ];

  static const Map<int, TableColumnWidth> _columnWidths = {
    0: FlexColumnWidth(0.8), // Day
    1: FlexColumnWidth(1.2), // Date
    2: FlexColumnWidth(1.2), // in time
    3: FlexColumnWidth(1.2), // out time
    4: FlexColumnWidth(1.1), // status
    5: FlexColumnWidth(1.2), // source
  };

  final TextEditingController _monthController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  final List<JobCardModel> _jobcardList = [];

  JobCardModel? summary;

  bool inProgressGetJobCard = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _monthController.text = _months[DateTime.now().month - 1];
    _yearController.text = DateTime.now().year.toString();
    _getJobCardList();
  }

  @override
  void dispose() {
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  // get api
  Future<void> _getJobCardList() async {
    if (!mounted) return;
    final requestId = ++_requestId;

    setState(() {
      inProgressGetJobCard = true;
      _jobcardList.clear();
      summary = null;
    });

    final String year = _yearController.text.trim();
    final int month = _months.indexOf(_monthController.text.trim()) + 1;

    ApiResponse response = await NetworkCaller.getRequest(
      url: "${Urls.jobcardUrl}?year=$year&month=$month",
      token: AuthController.accessToken,
    );

    // Purono request er response ignore korbe
    if (!mounted || requestId != _requestId) return;

    if (response.isSuccess) {
      final data = response.responseData;

      if (data['summary'] != null) {
        summary = JobCardModel.fromJson(data['summary']);
      }

      final List<dynamic> entries = data['data'] as List<dynamic>? ?? [];
      for (Map<String, dynamic> json in entries) {
        _jobcardList.add(JobCardModel.fromJson(json));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Text(response.errorMessage, textAlign: TextAlign.center),
        ),
      );
    }

    setState(() => inProgressGetJobCard = false);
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
        centerTitle: true,
        title: const Text(
          "Job Card",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
          child: Column(
            children: [
              if (summary != null) ...[
                _buildSummaryCard(),
                const SizedBox(height: 12),
              ],
              _buildFilterCard(),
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

  // ---------- Summary ----------
  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3EEFC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.person, size: 20, color: _purple),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${summary?.employeeName ?? "-"}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      '${summary?.month ?? "-"}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _buildStat(
                "Total Days",
                '${summary?.totalDays ?? 0}',
                Colors.blue,
              ),
              const SizedBox(width: 8),
              _buildStat(
                "Total Late",
                '${summary?.totalLate ?? 0}',
                Colors.orange,
              ),
              const SizedBox(width: 8),
              _buildStat(
                "Early Leave",
                '${summary?.totalEarly ?? 0} Mins.',
                Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, MaterialColor color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: color.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: color.shade800,
                ),
              ),
            ),
            Text(label, style: TextStyle(fontSize: 11, color: color.shade800)),
          ],
        ),
      ),
    );
  }

  // ---------- Year / Month ----------
  Widget _buildFilterCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: _yearController,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: _inputDecoration("Year").copyWith(counterText: ""),
              onChanged: (value) {
                if (value.length == 4) _getJobCardList();
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _monthController,
              readOnly: true,
              decoration: _inputDecoration("Month").copyWith(
                suffixIcon: const Icon(Icons.calendar_month, color: _purple),
              ),
              onTap: _pickMonth,
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );

    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: const Color(0xFFF9FAFB),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: _purple, width: 1.5),
      ),
    );
  }

  Future<void> _pickMonth() async {
    final String? picked = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text("Select Month"),
        children: _months.map((month) {
          return SimpleDialogOption(
            onPressed: () => Navigator.pop(context, month),
            child: Text(month),
          );
        }).toList(),
      ),
    );

    if (picked != null && mounted) {
      _monthController.text = picked;
      _getJobCardList();
    }
  }

  // ---------- Table ----------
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
                  _buildHeaderCell("Day"),
                  _buildHeaderCell("Date"),
                  _buildHeaderCell("In-Time"),
                  _buildHeaderCell("Out-Time"),
                  _buildHeaderCell("Status"),
                  _buildHeaderCell("Source"),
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
    if (inProgressGetJobCard) {
      return Center(child: CustomCircularProgressIndicator());
    }

    if (_jobcardList.isEmpty) {
      return Center(
        child: Text(
          "No data found",
          style: TextStyle(color: Colors.grey.shade600),
        ),
      );
    }

    return SingleChildScrollView(
      child: Table(
        columnWidths: _columnWidths,
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        border: TableBorder(
          horizontalInside: BorderSide(color: Colors.grey.shade200),
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
        children: List.generate(_jobcardList.length, _buildRow),
      ),
    );
  }

  TableRow _buildRow(int index) {
    final item = _jobcardList[index];
    final bool isToday = _isToday(item.date);
    final String day = item.day ?? "-";
    final String source = item.source ?? "";
    final String status = source.isNotEmpty
        ? (item.status ?? "")
        : (item.remarks ?? "");

    return TableRow(
      decoration: BoxDecoration(
        color: isToday
            ? Colors.blue.shade50
            : index.isEven
            ? Colors.white
            : Colors.grey.shade50,
      ),
      children: [
        // "Monday" -> "Mon"
        _buildDataCell(_buildText(day.length > 3 ? day.substring(0, 3) : day)),
        _buildDataCell(
          _buildText(
            formatDate(item.date),
            color: isToday ? Colors.blue.shade800 : Colors.black87,
            bold: isToday,
          ),
        ),
        _buildDataCell(_buildText(item.inTime ?? "-")),
        _buildDataCell(_buildText(item.outTime ?? "-")),
        _buildDataCell(_buildStatus(status)),
        _buildDataCell(_buildText(source.isEmpty ? "-" : source)),
      ],
    );
  }

  bool _isToday(String? value) {
    final date = DateTime.tryParse(value ?? "");
    return date != null && DateUtils.isSameDay(date, DateTime.now());
  }

  Widget _buildStatus(String status) {
    if (status.isEmpty) return _buildText("-");

    final text = status.toLowerCase();
    MaterialColor color = Colors.blueGrey;
    if (text.contains("absent")) {
      color = Colors.red;
    } else if (text.contains("late")) {
      color = Colors.orange;
    } else if (text.contains("present")) {
      color = Colors.green;
    } else if (text.contains("holiday")) {
      color = Colors.amber;
    } else if (text.contains("leave")) {
      color = Colors.blue;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        color: color.shade50,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 9,
          color: color.shade900,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildText(
    String text, {
    Color color = Colors.black87,
    bool bold = false,
  }) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 10,
        color: color,
        fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      ),
    );
  }

  String formatDate(String? value) {
    if (value == null || value.isEmpty) return "N/A";
    final date = DateTime.tryParse(value);
    return date == null ? "Invalid Date" : DateFormat('dd-MM-yy').format(date);
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color(0xFF4C3688),
          fontWeight: FontWeight.bold,
          fontSize: 10.5,
        ),
      ),
    );
  }

  Widget _buildDataCell(Widget child) {
    return Container(
      constraints: const BoxConstraints(minHeight: 46),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
      child: child,
    );
  }
}
