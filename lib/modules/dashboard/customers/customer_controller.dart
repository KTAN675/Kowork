import 'package:get/get.dart';

class CustomerController extends GetxController {

  /// search text
  String search = "";

  /// selected filter
  String filter = "All";

  /// static list for now (API later)
  final customers = [
    {
      "name": "Sophia Clark",
      "id": "12345",
      "image": "assets/images/user1.png",
      "type": "New",
      "status": "Property viewed",
    },
    {
      "name": "Ethan Miller",
      "id": "12345",
      "image": "assets/images/user2.png",
      "type": "Old",
      "status": "Pending visit",
    },
    {
      "name": "Olivia Davis",
      "id": "12345",
      "image": "assets/images/user3.png",
      "type": "New",
      "status": "Deal closed",
    },
    {
      "name": "Noah Wilson",
      "id": "12345",
      "image": "assets/images/user4.png",
      "type": "Old",
      "status": "Pending visit",
    },
    {
      "name": "Ava Martinez",
      "id": "12345",
      "image": "assets/images/user5.png",
      "type": "New",
      "status": "Pending visit",
    },
    {
      "name": "Liam Anderson",
      "id": "12345",
      "image": "assets/images/user6.png",
      "type": "Old",
      "status": "Pending visit",
    },
    {
      "name": "Isabella Taylor",
      "id": "12345",
      "image": "assets/images/user7.png",
      "type": "New",
      "status": "Property viewed",
    },
    {
      "name": "Mason Thomas",
      "id": "12345",
      "image": "assets/images/user8.png",
      "type": "Old",
      "status": "Deal closed",
    },
  ];

  /// filtered result getter
  List<Map<String, String>> get filtered {

    return customers.where((c) {

      final matchesSearch =
          search.isEmpty ||
              c["name"]!.toLowerCase().contains(search.toLowerCase());

      final matchesFilter =
          filter == "All" || c["type"] == filter;

      return matchesSearch && matchesFilter;

    }).toList();
  }

  void setSearch(String value) {
    search = value;
    update();
  }

  void setFilter(String value) {
    filter = value;
    update();
  }
}