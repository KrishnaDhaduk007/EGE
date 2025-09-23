import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/models/tep/web_address_model.dart';

class AddressController extends GetxController {
  // var addressList = <AddressData>[].obs;
  RxList<AddressData> addressList = <AddressData>[].obs;
  var selectedIndex = 0.obs;

  void selectAddress(int index) {
    selectedIndex.value = index;
    print("Selected Index: $index");
  }


  @override
  void onInit() {
    super.onInit();
    loadInitialAddresses();
  }

  void loadInitialAddresses() {
    addressList.assignAll([
      AddressData(
        type: 'Home',
        icon: Icons.home,
        address: '3997 Bunchview Dr. Richardson,',
        city: 'California, United States',
        phone: '(405) 555-0128',
      ),
      AddressData(
        type: 'Office',
        icon: Icons.business,
        address: 'Green Avenue, San Francisco,',
        city: 'California, United States',
        phone: '(219) 555-0114',
      ),
      AddressData(
        type: 'Office 2',
        icon: Icons.business,
        address: 'Gilman, San Francisco,',
        city: 'California, United States',
        phone: '(219) 555-0114',
      ),
      AddressData(
        type: 'Office 3',
        icon: Icons.business,
        address: 'Broadway, New York,',
        city: 'New York, United States',
        phone: '(212) 555-0128',
      ),
      AddressData(
        type: 'Office 4',
        icon: Icons.business,
        address: 'High Street, Boston,',
        city: 'Massachusetts, United States',
        phone: '(617) 555-0140',
      ),
      AddressData(
        type: 'Office 5',
        icon: Icons.business,
        address: 'Market Street, Chicago,',
        city: 'Illinois, United States',
        phone: '(312) 555-0136',
      ),
      AddressData(
        type: 'Office 6',
        icon: Icons.business,
        address: 'Pine Avenue, Seattle,',
        city: 'Washington, United States',
        phone: '(206) 555-0133',
      ),
      AddressData(
        type: 'Office 7',
        icon: Icons.business,
        address: 'Main Road, Austin,',
        city: 'Texas, United States',
        phone: '(512) 555-0110',
      ),
      AddressData(
        type: 'Office 8',
        icon: Icons.business,
        address: 'King Street, Miami,',
        city: 'Florida, United States',
        phone: '(305) 555-0162',
      ),
    ]);
  }

  void addAddress(AddressData address) {
    addressList.add(address);
  }
}
