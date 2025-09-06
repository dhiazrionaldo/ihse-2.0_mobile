import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/profile/api_profile.dart';
import '../../../model/profile.dart';

class ProfileWidget extends StatelessWidget {
  final ProfileServices _profileServices = ProfileServices();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _profileServices.getProfile(),
      builder: (context, snapshot) {
        // List<EquipmentChartModel> chartEquipment = snapshot.data ?? [];
        // List<IncidentSummaryModel> chartSummary = snapshot.data ?? [];
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else if (snapshot.hasData) {
          List<ProfileModel> profile = snapshot.data ?? [];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch, // Added
            children: [
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                color: Color.fromARGB(242, 255, 255, 255),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Added
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            child: Icon(
                              Icons.account_box_rounded,
                              color: Color.fromARGB(255, 2, 95, 164),
                            ),
                            backgroundColor: Colors.white10.withOpacity(0),
                          ),
                          SizedBox(width: 10),
                          FittedBox(
                            child: Text(
                              "profile".toUpperCase(),
                              style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              alignment: Alignment.topLeft,
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                  border: Border.all(width: 0.5),
                                  borderRadius: BorderRadius.circular(20)),
                              child: Column(
                                children: [
                                  Text(
                                    'id'.toUpperCase(),
                                    style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 10),
                                  ...profile.map((data) {
                                    return Column(
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            data.id!,
                                            style: GoogleFonts.montserrat(),
                                          ),
                                        ),
                                      ],
                                    );
                                  })
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              alignment: Alignment.topLeft,
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                  border: Border.all(width: 0.5),
                                  borderRadius: BorderRadius.circular(20)),
                              child: Column(
                                children: [
                                  Text(
                                    'user name'.toUpperCase(),
                                    style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 10),
                                  ...profile.map((data) {
                                    return Column(
                                      children: [
                                        Container(
                                          alignment: Alignment.center,
                                          child: Text(
                                            data.userName!,
                                            style: GoogleFonts.montserrat(),
                                          ),
                                        ),
                                      ],
                                    );
                                  })
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              alignment: Alignment.topLeft,
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                  border: Border.all(width: 0.5),
                                  borderRadius: BorderRadius.circular(20)),
                              child: Column(
                                children: [
                                  Text(
                                    'terminal'.toUpperCase(),
                                    style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 10),
                                  ...profile.map((data) {
                                    return Column(
                                      children: [
                                        Container(
                                          alignment: Alignment.center,
                                          child: Text(
                                            data.categoryName!,
                                            style: GoogleFonts.montserrat(),
                                          ),
                                        ),
                                      ],
                                    );
                                  })
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        } else {
          return Text('Cookies: N/A');
        }
      },
    );
  }
}
