import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/app/url.dart';
import 'package:hrxpertprodesign/core/services/network_caller.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';
import 'package:hrxpertprodesign/features/home/data/models/jobcard_model.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/customer_bottom_nav_controller.dart';
import 'package:intl/intl.dart';

class JobcardScreen extends StatefulWidget {
  final int fromTabIndex;

  const JobcardScreen({super.key, this.fromTabIndex = 0});

  @override
  State<JobcardScreen> createState() => _JobcardScreenState();
}

class _JobcardScreenState extends State<JobcardScreen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _monthController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  final List<JobCardModel> _jobcardList = [];

  JobCardModel? summary;

  bool inProgressGetJobCard = false;

  final dayMap = {
    "Monday": "Mon",
    "Tuesday": "Tue",
    "Wednesday": "Wed",
    "Thursday": "Thu",
    "Friday": "Fri",
    "Saturday": "Sat",
    "Sunday": "Sun",
  };

  String _getMonthNumber(String monthName) {
    Map<String, String> months = {
      "Jan": "1",
      "Feb": "2",
      "Mar": "3",
      "Apr": "4",
      "May": "5",
      "Jun": "6",
      "Jul": "7",
      "Aug": "8",
      "Sep": "9",
      "Oct": "10",
      "Nov": "11",
      "Dec": "12",
    };
    return months[monthName] ?? "";
  }

  // get api
  Future<void> _getJobCardList() async {
    if (!mounted) return;

    setState(() {
      inProgressGetJobCard = true;
      _jobcardList.clear();
      summary = null;
    });

    String selectedYear = _yearController.text.trim();
    String selectedMonth = _getMonthNumber(_monthController.text.trim());

    String url = "${Urls.jobcardUrl}?year=$selectedYear&month=$selectedMonth";

    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final jobcarddata = response.responseData;

      if (jobcarddata['summary'] != null) {
        summary = JobCardModel.fromJson(jobcarddata['summary']);
      }

      final List<dynamic> entries = jobcarddata['data'] as List<dynamic>? ?? [];
      for (Map<String, dynamic> json in entries) {
        _jobcardList.add(JobCardModel.fromJson(json));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Center(
            child: Text(
              response.errorMessage,
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }

    if (mounted) {
      setState(() {
        inProgressGetJobCard = false;
      });
    }
  }

  @override
  void initState() {
    _monthController.text = DateFormat('MMM').format(DateTime.now());
    _yearController.text = DateTime.now().year.toString();
    _getJobCardList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
        centerTitle: true,

        title: const Text(
          "Job Card",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),

      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.only(top: 8, left: 12, right: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Info Section
              summary != null
                  ? Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Name: ",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500, // Bold part
                                  ),
                                ),
                                TextSpan(
                                  text: summary!.employeeName,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400, // Normal part
                                  ),
                                ),
                              ],
                            ),
                          ),

                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Month: ",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text: summary!.month,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Total Days: ",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text: summary!.totalDays.toString(),

                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Total Late: ",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text: summary!.totalLate.toString(),
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Total Early Leave: ",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      "${summary!.totalEarly.toString()} Mins.",

                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : Center(child: CustomCircularProgressIndicator()),

              SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _yearController,
                      readOnly: false,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      decoration: InputDecoration(
                        counterText: "",
                        labelText: "Year",

                        filled: true,
                        fillColor: Colors.white,

                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.0,
                          ),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.0,
                          ),
                        ),

                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.0,
                          ),
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),

                      onChanged: (value) {
                        if (value.length == 4) {
                          _getJobCardList();
                        }
                      },
                    ),
                  ),

                  SizedBox(width: 20),
                  Expanded(
                    child: TextField(
                      controller: _monthController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "Month",
                        suffixIcon: Icon(
                          Icons.calendar_month,
                          color: Color(0xFF8F66DC),
                        ),
                        filled: true,
                        fillColor: Colors.white,

                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.0,
                          ),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.0,
                          ),
                        ),

                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.0,
                          ),
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onTap: () async {
                        // 1-12 পর্যন্ত মাসের লিস্ট
                        List<String> months = [
                          "Jan",
                          "Feb",
                          "Mar",
                          "Apr",
                          "May",
                          "Jun",
                          "Jul",
                          "Aug",
                          "Sep",
                          "Oct",
                          "Nov",
                          "Dec",
                        ];

                        String? pickedMonth = await showDialog<String>(
                          context: context,
                          builder: (BuildContext context) {
                            return SimpleDialog(
                              title: Text("Select Month"),
                              children: months.map((month) {
                                return SimpleDialogOption(
                                  onPressed: () {
                                    Navigator.pop(context, month);
                                  },
                                  child: Text(month),
                                );
                              }).toList(),
                            );
                          },
                        );

                        if (pickedMonth != null) {
                          _monthController.text = pickedMonth;
                          _getJobCardList();
                        }
                      },
                    ),
                  ),
                ],
              ),

              // search box done
              SizedBox(height: 16),

              // Clean, Professional Combined Table
              Expanded(
                child: SingleChildScrollView(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Table(
                      columnWidths: const {
                        0: FlexColumnWidth(1.0), // Day
                        1: FlexColumnWidth(1.2), // Date
                        2: FlexColumnWidth(1.2), // in time
                        3: FlexColumnWidth(1.2), // out time
                        4: FlexColumnWidth(0.8), // status
                        5: FlexColumnWidth(1.4), // source
                      },
                      // Modern lightweight borders instead of heavy black dividers
                      border: TableBorder.all(
                        color: Colors.grey.shade200,
                        width: 1,
                      ),
                      children: [
                        // Header
                        TableRow(
                          decoration: const BoxDecoration(
                            color: Color(
                              0xFFF4F6F9,
                            ), // Subtle grey professional background
                          ),
                          children: [
                            _buildHeaderCell("Day"),
                            _buildHeaderCell("Date"),
                            _buildHeaderCell("In-Time"),
                            _buildHeaderCell("Out-Time"),
                            _buildHeaderCell("Status"),
                            _buildHeaderCell("Source"),
                          ],
                        ),

                        ...List.generate(_jobcardList.length, (index) {
                          final item = _jobcardList[index];
                          // Zebra striping effect for excellent data scannability
                          final isEven = index % 2 == 0;

                          return TableRow(
                            decoration: BoxDecoration(
                              color: isEven
                                  ? Colors.white
                                  : Colors.grey.shade50,
                            ),
                            children: [
                              _buildDataCell(
                                Text(
                                  dayMap[item.day] ?? item.day ?? "-",
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ),
                              _buildDataCell(
                                Builder(
                                  builder: (context) {
                                    final now = DateTime.now();
                                    final today = DateTime(
                                      now.year,
                                      now.month,
                                      now.day,
                                    );

                                    final itemDate = DateTime.parse(
                                      item.date.toString(),
                                    );
                                    final compareDate = DateTime(
                                      itemDate.year,
                                      itemDate.month,
                                      itemDate.day,
                                    );

                                    bool isToday = compareDate.isAtSameMomentAs(
                                      today,
                                    );

                                    return Text(
                                      formatDate(item.date),
                                      style: TextStyle(
                                        fontSize: 10,

                                        color: isToday
                                            ? Colors.blue
                                            : Colors.black,
                                        fontWeight: isToday
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              _buildDataCell(
                                Text(
                                  item.inTime!,
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ),
                              _buildDataCell(
                                Text(
                                  item.outTime!,
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ),

                              _buildDataCell(
                                Text(
                                  (item.source != null &&
                                          item.source!.isNotEmpty)
                                      ? item.status!
                                      : (item.remarks ?? ''),
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ),

                              _buildDataCell(
                                Text(
                                  item.source!,
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ),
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

  String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return "N/A";
    try {
      DateTime inputDate = DateTime.parse(dateStr);
      return DateFormat('dd-MM-yy').format(inputDate);
    } catch (e) {
      return "Invalid Date";
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _dateController.dispose();
    _monthController.dispose();
    _yearController.dispose();
  }

  // 2 table
  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color(0xFF34495E),
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _buildDataCell(
    Widget child, {
    Alignment alignment = Alignment.center,
  }) {
    return Container(
      height: 48, // Reduced from 55 to match clean dashboard design standards
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: child,
    );
  }
}
