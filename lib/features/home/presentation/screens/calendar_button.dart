import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/app/url.dart';
import 'package:hrxpertprodesign/core/services/network_caller.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';
import 'package:hrxpertprodesign/features/home/data/models/calendar_model.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/customer_bottom_nav_controller.dart';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
// TODO: apnar purono file er project import gulo ekhane boshan

class CalendarButtonScreen extends StatefulWidget {
  final int fromTabIndex;
  const CalendarButtonScreen({super.key, this.fromTabIndex = 0});

  @override
  State<CalendarButtonScreen> createState() => _CalendarButtonScreenState();
}

class _CalendarButtonScreenState extends State<CalendarButtonScreen> {
  final TextEditingController _yearTEcontroller = TextEditingController();
  final TextEditingController _monthTEcontroller = TextEditingController();

  final List<CalendarModel> _calenderlist = [];

  bool inprogresscalendar = false;

  CalendarModel? summary;
  int? apiYear;
  int? apiMonth;
  int _requestId = 0;

  static const List<String> _months = [
    "Jan", "Feb", "Mar", "Apr", "May", "Jun", //
    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
  ];

  final dayMap = {
    "Monday": "Mon",
    "Tuesday": "Tue",
    "Wednesday": "Wed",
    "Thursday": "Thu",
    "Friday": "Fri",
    "Saturday": "Sat",
    "Sunday": "Sun",
  };

  Future<void> _getCalendarList() async {
    if (!mounted) return;
    final requestId = ++_requestId;

    setState(() {
      _calenderlist.clear();
      summary = null;
      inprogresscalendar = true;
    });

    final String selectedYear = _yearTEcontroller.text.trim();
    final int selectedMonth =
        _months.indexOf(_monthTEcontroller.text.trim()) + 1;

    final String url =
        "${Urls.calendarUrl}?year=$selectedYear&month=$selectedMonth";

    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    // Purono request er response ignore korbe
    if (!mounted || requestId != _requestId) return;

    if (response.isSuccess) {
      final calendardata = response.responseData;

      apiYear = calendardata['filters']['year'];
      apiMonth = calendardata['filters']['month'];

      _yearTEcontroller.text = apiYear.toString();
      _monthTEcontroller.text = _months[apiMonth! - 1];

      summary = CalendarModel.fromSummaryJson(calendardata['data']);

      for (final item
          in calendardata['data']['entries'] as List<dynamic>? ?? []) {
        _calenderlist.add(CalendarModel.fromEntryJson(item));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Center(
            child: Text(
              response.errorMessage,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }

    setState(() => inprogresscalendar = false);
  }

  @override
  void initState() {
    super.initState();
    _yearTEcontroller.text = DateTime.now().year.toString();
    _monthTEcontroller.text = _months[DateTime.now().month - 1];
    _getCalendarList();
  }

  @override
  void dispose() {
    _yearTEcontroller.dispose();
    _monthTEcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.offAll(() => BottomNavControllerScreen());
          },
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        centerTitle: true,
        title: const Text(
          "Calendar",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              if (summary != null)
                _buildSummaryCard()
              else if (inprogresscalendar)
                Center(child: CustomCircularProgressIndicator()),

              const SizedBox(height: 20),

              Row(
                children: [
                  const Text(
                    "Year",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextFormField(
                      controller: _yearTEcontroller,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      decoration: _inputDecoration().copyWith(counterText: ""),
                      onChanged: (value) {
                        if (value.length == 4) {
                          _getCalendarList();
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Month",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      controller: _monthTEcontroller,
                      readOnly: true,
                      decoration: _inputDecoration().copyWith(
                        suffixIcon: const Icon(
                          Icons.calendar_month,
                          color: Color(0xFF8F66DC),
                        ),
                      ),
                      onTap: _pickMonth,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Table(
                      columnWidths: const {
                        0: FlexColumnWidth(1.2), // Date
                        1: FlexColumnWidth(1.0), // Day
                        2: FlexColumnWidth(1.4), // Leave Type
                        3: FlexColumnWidth(1.2), // Remarks
                      },
                      defaultVerticalAlignment:
                          TableCellVerticalAlignment.middle,
                      border: TableBorder.all(
                        color: Colors.grey.shade300,
                        width: 1,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      children: [
                        TableRow(
                          decoration: const BoxDecoration(
                            color: Color(0xFFF4F6F9),
                          ),
                          children: [
                            _buildHeaderCell("Date"),
                            _buildHeaderCell("Day"),
                            _buildHeaderCell("Leave Type"),
                            _buildHeaderCell("Remarks"),
                          ],
                        ),
                        ...List.generate(_calenderlist.length, (index) {
                          final item = _calenderlist[index];
                          final isEven = index % 2 == 0;
                          final isHoliday =
                              item.leaveType == "Weekly Holiday" ||
                              item.leaveType == "Govt. Holiday";

                          return TableRow(
                            decoration: BoxDecoration(
                              color: isHoliday
                                  ? Colors.amber.shade50
                                  : isEven
                                  ? Colors.white
                                  : Colors.grey.shade50,
                            ),
                            children: [
                              _buildDataCell(formatServerDate(item.date ?? "")),
                              _buildDataCell(
                                dayMap[item.day] ?? item.day ?? "-",
                              ),
                              _buildDataCell(
                                item.leaveType ?? "-",
                                color: isHoliday
                                    ? Colors.amber.shade900
                                    : Colors.black,
                                fontWeight: isHoliday
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                              _buildDataCell(item.remarks ?? "-"),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: widget.fromTabIndex,
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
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
          _buildSummaryItem(
            Icons.business_rounded,
            "Company",
            summary?.companyName ?? "-",
          ),
          Divider(height: 20, color: Colors.grey.shade200),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: _buildSummaryItem(
                  Icons.date_range_rounded,
                  "Period",
                  summary?.calendarPeriod ?? "-",
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: _buildSummaryItem(
                  Icons.event_available_rounded,
                  "Total Days",
                  "${summary?.totalDays ?? 0}",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF3EEFC),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: const Color(0xFF8F66DC)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _pickMonth() async {
    final String? pickedMonth = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text("Select Month"),
          children: _months.map((month) {
            return SimpleDialogOption(
              onPressed: () => Navigator.pop(context, month),
              child: Text(month),
            );
          }).toList(),
        );
      },
    );

    if (pickedMonth != null && mounted) {
      _monthTEcontroller.text = pickedMonth;
      _getCalendarList();
    }
  }

  String formatServerDate(String dateString) {
    try {
      DateTime parsedDate = DateFormat("dd MMM, yyyy").parse(dateString);
      return DateFormat("dd-MMM-yy").format(parsedDate);
    } catch (e) {
      return dateString;
    }
  }

  InputDecoration _inputDecoration() {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );

    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: Color(0xFF8F66DC), width: 1.5),
      ),
    );
  }

  Widget _buildSummaryText(String label, String value) {
    return Text.rich(
      TextSpan(
        style: const TextStyle(color: Colors.black, fontSize: 14),
        children: [
          TextSpan(
            text: "$label: ",
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          TextSpan(text: value),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color(0xFF34495E),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildDataCell(
    String text, {
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 11, color: color, fontWeight: fontWeight),
      ),
    );
  }
}

// class CalendarButtonScreen extends StatefulWidget {
//   final int fromTabIndex;
//   const CalendarButtonScreen({super.key, this.fromTabIndex = 0});

//   @override
//   State<CalendarButtonScreen> createState() => _CalendarButtonScreenState();
// }

// class _CalendarButtonScreenState extends State<CalendarButtonScreen> {
//   TextEditingController _yearTEcontroller = TextEditingController();
//   TextEditingController _monthTEcontroller = TextEditingController();

//   final List<CalendarModel> _calenderlist = [];

//   bool inprogresscalendar = false;

//   CalendarModel? summary;
//   int? apiYear;
//   int? apiMonth;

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

//   Future<void> _getCalendarList() async {
//     if (!mounted) return;
//     setState(() {
//       _calenderlist.clear();
//       inprogresscalendar = true;
//     });

//     String selectedYear = _yearTEcontroller.text.trim();
//     String selectedMonth = _getMonthNumber(_monthTEcontroller.text.trim());

//     String url = "${Urls.calendarUrl}?year=$selectedYear&month=$selectedMonth";

//     ApiResponse response = await NetworkCaller.getRequest(
//       url: url,
//       token: AuthController.accessToken,
//     );

//     if (response.isSuccess) {
//       final calendardata = response.responseData;

//       apiYear = calendardata['filters']['year'];
//       apiMonth = calendardata['filters']['month'];

//       _yearTEcontroller.text = apiYear.toString();
//       _monthTEcontroller.text = DateFormat(
//         'MMM',
//       ).format(DateTime(apiYear!, apiMonth!));

//       summary = CalendarModel.fromSummaryJson(calendardata['data']);

//       for (final item
//           in calendardata['data']['entries'] as List<dynamic>? ?? []) {
//         _calenderlist.add(CalendarModel.fromEntryJson(item));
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
//         inprogresscalendar = false;
//       });
//     }
//   }

//   @override
//   void initState() {
//     // TODO: implement initState

//     _yearTEcontroller.text = DateTime.now().year.toString();
//     _monthTEcontroller.text = DateFormat('MMM').format(DateTime.now());
//     _getCalendarList();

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
//           icon: Icon(Icons.arrow_back_ios, color: Colors.black),
//         ),
//         centerTitle: true,

//         title: const Text(
//           "Calendar",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
//         ),
//       ),

//       body: ScreenBackground(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             children: [

//               summary != null
//                   ? Center(
//                       child: Column(
//                         children: [
//                           // Company Name
//                           RichText(
//                             text: TextSpan(
//                               style: const TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 14,
//                               ),
//                               children: [
//                                 const TextSpan(
//                                   text: "Company: ",
//                                   style: TextStyle(fontWeight: FontWeight.w500),
//                                 ),
//                                 TextSpan(text: summary?.companyName ?? "-"),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           // Period
//                           RichText(
//                             text: TextSpan(
//                               style: const TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 14,
//                               ),
//                               children: [
//                                 const TextSpan(
//                                   text: "Period: ",
//                                   style: TextStyle(fontWeight: FontWeight.w500),
//                                 ),
//                                 TextSpan(text: summary?.calendarPeriod ?? "-"),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(height: 4),

//                           // Total Days
//                           RichText(
//                             text: TextSpan(
//                               style: const TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 14,
//                               ),
//                               children: [
//                                 const TextSpan(
//                                   text: "Total Days: ",
//                                   style: TextStyle(fontWeight: FontWeight.w500),
//                                 ),
//                                 TextSpan(text: "${summary?.totalDays ?? 0}"),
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
//                   Text(
//                     "Year",
//                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//                   ),
//                   SizedBox(width: 3),

//                   Expanded(
//                     child: TextFormField(
//                       controller: _yearTEcontroller,
//                       readOnly: false,
//                       keyboardType: TextInputType.number,
//                       maxLength: 4,
//                       decoration: InputDecoration(
//                         counterText: "",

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
//                           _getCalendarList();
//                         }
//                       },
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Text(
//                     "Month",
//                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//                   ),
//                   SizedBox(width: 3),
//                   Expanded(
//                     child: TextField(
//                       controller: _monthTEcontroller,
//                       readOnly: true,
//                       decoration: InputDecoration(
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
//                           _monthTEcontroller.text = pickedMonth;
//                           _getCalendarList();
//                         }
//                       },
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               // Clean, Professional Combined Table
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: Table(
//                       columnWidths: const {
//                         0: FlexColumnWidth(1.2), // Day
//                         1: FlexColumnWidth(1.0), // Date
//                         2: FlexColumnWidth(1.4), // in time
//                         3: FlexColumnWidth(1.2), // out time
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
//                             _buildHeaderCell("Date"),
//                             _buildHeaderCell("Day"),
//                             _buildHeaderCell("Leave Type"),
//                             _buildHeaderCell("Remarks"),
//                           ],
//                         ),

//                         ...List.generate(_calenderlist.length, (index) {
//                           final item = _calenderlist[index];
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
//                                   formatServerDate(item.date ?? ""),
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               _buildDataCell(
//                                 Text(
//                                   dayMap[item.day] ?? item.day ?? "-",
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),
//                               _buildDataCell(
//                                 Text(
//                                   item.leaveType ?? "-",
//                                   textAlign: TextAlign.center,
//                                   style: TextStyle(
//                                     fontSize: 12,

//                                     color:
//                                         (item.leaveType == "Weekly Holiday" ||
//                                             item.leaveType == "Govt. Holiday")
//                                         ? Colors.amber
//                                         : Colors.black,
//                                     fontWeight:
//                                         (item.leaveType == "Weekly Holiday" ||
//                                             item.leaveType == "Govt. Holiday")
//                                         ? FontWeight.w600
//                                         : FontWeight.normal,
//                                   ),
//                                 ),
//                               ),

//                               _buildDataCell(
//                                 Text(
//                                   item.remarks ?? "-",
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

//   String formatServerDate(String dateString) {
//     try {
//       DateFormat inputFormat = DateFormat("dd MMM, yyyy");
//       DateTime parsedDate = inputFormat.parse(dateString);

//       return DateFormat("dd-MMM-yy").format(parsedDate);
//     } catch (e) {
//       return dateString;
//     }
//   }

//   @override
//   void dispose() {
//     // TODO: implement dispose
//     _yearTEcontroller.dispose();
//     _monthTEcontroller.dispose();
//     super.dispose();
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
