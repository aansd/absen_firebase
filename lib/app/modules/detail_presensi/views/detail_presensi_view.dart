import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/detail_presensi_controller.dart';

class DetailPresensiView extends GetView<DetailPresensiController> {
  final Map<String, dynamic> data = Get.arguments;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Presensi'), centerTitle: true),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Container(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "${DateFormat.yMMMMEEEEd().format(DateTime.parse(data['date']))}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
                SizedBox(height: 10),
                Text("masuk", style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  "Jam : ${DateFormat.jms().format(DateTime.parse(data['masuk']['date']))}",
                ),
                Text(
                  "Posisi : ${data['masuk']['lat']}, ${data['masuk']['long']}",
                ),
                Text("Status : ${data['masuk']['status']}"),
                Text("Jarak : ${data['masuk']['distance'].round()} meter"),
                Text("Address : ${data['masuk']['address']}"),
                SizedBox(height: 20),
                Text("keluar", style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  data['keluar']?['date'] == null
                      ? 'Jam : -'
                      : "Jam : ${DateFormat.jms().format(DateTime.parse(data['keluar']['date']))}",
                ),
                Text(
                  data['keluar']?['lat'] == null &&
                          data['keluar']?['long'] == null
                      ? 'Posisi : -'
                      : "Posisi : ${data['keluar']['lat']}, ${data['keluar']['long']}",
                ),
                Text(
                  data['keluar']?['status'] == null
                      ? 'Status : -'
                      : "Status : ${data['keluar']['status']}",
                ),
                Text(
                  data['keluar']?['distance'] == null
                      ? 'Jarak : -'
                      : "Jarak : ${data['keluar']['distance'].round()} meter",
                ),
                Text(
                  data['keluar']?['address'] == null
                      ? 'Address : -'
                      : "Address : ${data['keluar']['address']}",
                ),
                SizedBox(height: 20),
              ],
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.grey[200],
            ),
          ),
        ],
      ),
    );
  }
}
