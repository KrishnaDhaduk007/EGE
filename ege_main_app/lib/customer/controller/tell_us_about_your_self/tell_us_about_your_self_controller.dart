import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constant.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';

class TellUsAboutYourSelfController extends GetxController {
  late TabController tabController;
  int currentStep = 0;

  // Step 1 data
  String selectedSelling = "I'm not selling products yet";
  List<String> selectedSources = [];
  String selectedRevenue = '₹100 - ₹1,000';
  String selectedIndustry = 'Trading';

  // Step 2 data
  String selectedCountry = 'India';
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  var selectedProvince = ''.obs;
  var selectedCity = ''.obs;

  // Postal code mapping organized by state and city
  final Map<String, Map<String, List<String>>> stateCityPostalCodes = {};

  // Flatten the state-city-postal code structure for easy lookup
  final Map<String, Map<String, String>> postalCodeToLocation = {};

  @override
  void onInit() {
    super.onInit();
    _initializePostalCodeMapping();
  }

  // Initialize the postal code mapping
  void _initializePostalCodeMapping() {
    stateCityPostalCodes['Delhi'] = {
      'New Delhi': ['110001', '110002', '110003', '110004', '110005'],
      'Old Delhi': ['110006', '110007', '110008', '110009'],
      'North Delhi': ['110010', '110011', '110012', '110013'],
      'South Delhi': ['110014', '110015', '110016', '110017'],
      'East Delhi': ['110018', '110019', '110020', '110021'],
      'West Delhi': ['110022', '110023', '110024', '110025'],
      'Central Delhi': ['110026', '110027', '110028', '110029'],
      'North East Delhi': ['110030', '110031', '110032', '110033'],
      'North West Delhi': ['110034', '110035', '110036', '110037'],
      'South West Delhi': ['110038', '110039', '110040', '110041'],
      'Shahdara': ['110032', '110093', '110094', '110095'],
      'Rohini': ['110042', '110085', '110086', '110087'],
      'Dwarka': ['110045', '110046', '110047', '110048'],
      'Pitampura': ['110034', '110088', '110089', '110090'],
      'Janakpuri': ['110058', '110059', '110060', '110061'],
      'Lajpat Nagar': ['110024', '110065', '110066', '110067'],
      'Greater Kailash': ['110048', '110065', '110066', '110067'],
      'Hauz Khas': ['110016', '110067', '110068', '110069'],
      'Green Park': ['110016', '110070', '110071', '110072'],
    };
    stateCityPostalCodes['Maharashtra'] = {
      'Mumbai': [
        '400001', '400002', '400003', '400004', '400005', '400006', '400007', '400008', '400009', '400010',
        '400011', '400012', '400013', '400014', '400015', '400016', '400017', '400018', '400019', '400020',
        '400021', '400022', '400023', '400024', '400025', '400026', '400027', '400028', '400029', '400030',
        '400031', '400032', '400033', '400034', '400035', '400036', '400037', '400038', '400039', '400040',
        '400041', '400042', '400043', '400044', '400045', '400046', '400047', '400048', '400049', '400050',
        '400051', '400052', '400053', '400054', '400055', '400056', '400057', '400058', '400059', '400060',
        '400061', '400062', '400063', '400064', '400065', '400066', '400067', '400068', '400069', '400070',
        '400071', '400072', '400073', '400074', '400075', '400076', '400077', '400078', '400079', '400080',
        '400081', '400082', '400083', '400084', '400085', '400086', '400087', '400088', '400089', '400090',
        '400091', '400092', '400093', '400094', '400095', '400096', '400097', '400098', '400099', '400100'
      ],
      'Pune': ['411001', '411002', '411003', '411004', '411005', '411006', '411007', '411008', '411009', '411010'],
      'Nagpur': ['440001', '440002', '440003', '440004', '440005', '440006', '440007', '440008', '440009', '440010'],
      'Thane': ['400601', '400602', '400603', '400604', '400605', '400606', '400607', '400608', '400609', '400610'],
      'Nashik': ['422001', '422002', '422003', '422004', '422005', '422006', '422007', '422008', '422009', '422010'],
      'Aurangabad': ['431001', '431002', '431003', '431004', '431005', '431006', '431007', '431008', '431009', '431010'],
      'Solapur': ['413001', '413002', '413003', '413004', '413005', '413006', '413007', '413008', '413009', '413010'],
    };
    stateCityPostalCodes['Gujarat'] = {
      'Ahmedabad': [
        '380001', '380002', '380003', '380004', '380005', '380006', '380007', '380008', '380009', '380010',
        '380011', '380012', '380013', '380014', '380015', '380016', '380017', '380018', '380019', '380020',
        '380021', '380022', '380023', '380024', '380025', '380026', '380052', '380053', '380054', '380055',
        '380058', '380059', '380060', '380061', '382330', '382335', '382340', '382345', '382350', '382355'
      ],
      'Surat': ['395001', '395002', '395003', '395004', '395005', '395006', '395007', '395008', '395009', '395010'],
      'Vadodara': ['390001', '390002', '390003', '390004', '390005', '390006', '390007', '390008', '390009', '390010'],
      'Rajkot': ['360001', '360002', '360003', '360004', '360005', '360006', '360007', '360008', '360009', '360010'],
      'Bhavnagar': ['364001', '364002', '364003', '364004', '364005', '364006', '364007', '364008', '364009', '364010'],
      'Jamnagar': ['361001', '361002', '361003', '361004', '361005', '361006', '361007', '361008', '361009', '361010'],
      'Junagadh': ['362001', '362002', '362003', '362004', '362005', '362006', '362007', '362008', '362009', '362010'],
      'Gandhinagar': ['382001', '382002', '382003', '382004', '382005', '382006', '382007', '382008', '382009', '382010'],
      'Anand': ['388001', '388002', '388003', '388120', '388121', '388130', '388140', '388150', '388160', '388170'],
      'Bharuch': ['392001', '392002', '392003', '392004', '392005', '392011', '392012', '392015', '392020', '392025'],
    };
    stateCityPostalCodes['Karnataka'] = {
      'Bengaluru': [
        '560001', '560002', '560003', '560004', '560005', '560006', '560007', '560008', '560009', '560010',
        '560011', '560012', '560013', '560014', '560015', '560016', '560017', '560018', '560019', '560020',
        '560021', '560022', '560023', '560024', '560025', '560026', '560027', '560028', '560029', '560030',
        '560031', '560032', '560033', '560034', '560035', '560036', '560037', '560038', '560039', '560040',
        '560041', '560042', '560043', '560044', '560045', '560046', '560047', '560048', '560049', '560050',
        '560051', '560052', '560053', '560054', '560055', '560056', '560057', '560058', '560059', '560060',
        '560061', '560062', '560063', '560064', '560065', '560066', '560067', '560068', '560069', '560070',
        '560071', '560072', '560073', '560074', '560075', '560076', '560077', '560078', '560079', '560080',
        '560081', '560082', '560083', '560084', '560085', '560086', '560087', '560088', '560089', '560090',
        '560091', '560092', '560093', '560094', '560095', '560096', '560097', '560098', '560099', '560100'
      ],
      'Mysuru': ['570001', '570002', '570003', '570004', '570005', '570006', '570007', '570008', '570009', '570010'],
      'Hubballi': ['580020', '580021', '580022', '580023', '580024', '580025', '580026', '580027', '580028', '580029'],
      'Mangaluru': ['575001', '575002', '575003', '575004', '575005', '575006', '575007', '575008', '575009', '575010'],
      'Belagavi': ['590001', '590002', '590003', '590004', '590005', '590006', '590007', '590008', '590009', '590010'],
    };
    stateCityPostalCodes['Tamil Nadu'] = {
      'Chennai': [
        '600001', '600002', '600003', '600004', '600005', '600006', '600007', '600008', '600009', '600010',
        '600011', '600012', '600013', '600014', '600015', '600016', '600017', '600018', '600019', '600020',
        '600021', '600022', '600023', '600024', '600025', '600026', '600027', '600028', '600029', '600030',
        '600031', '600032', '600033', '600034', '600035', '600036', '600037', '600038', '600039', '600040',
        '600041', '600042', '600043', '600044', '600045', '600046', '600047', '600048', '600049', '600050',
        '600051', '600052', '600053', '600054', '600055', '600056', '600057', '600058', '600059', '600060',
        '600061', '600062', '600063', '600064', '600065', '600066', '600067', '600068', '600069', '600070',
        '600071', '600072', '600073', '600074', '600075', '600076', '600077', '600078', '600079', '600080',
        '600081', '600082', '600083', '600084', '600085', '600086', '600087', '600088', '600089', '600090',
        '600091', '600092', '600093', '600094', '600095', '600096', '600097', '600098', '600099', '600100'
      ],
      'Coimbatore': ['641001', '641002', '641003', '641004', '641005', '641006', '641007', '641008', '641009', '641010'],
      'Madurai': ['625001', '625002', '625003', '625004', '625005', '625006', '625007', '625008', '625009', '625010'],
      'Tiruchirappalli': ['620001', '620002', '620003', '620004', '620005', '620006', '620007', '620008', '620009', '620010'],
      'Salem': ['636001', '636002', '636003', '636004', '636005', '636006', '636007', '636008', '636009', '636010'],
    };
    stateCityPostalCodes['Telangana'] = {
      'Hyderabad': [
        '500001', '500002', '500003', '500004', '500005', '500006', '500007', '500008', '500009', '500010',
        '500011', '500012', '500013', '500014', '500015', '500016', '500017', '500018', '500019', '500020',
        '500021', '500022', '500023', '500024', '500025', '500026', '500027', '500028', '500029', '500030',
        '500031', '500032', '500033', '500034', '500035', '500036', '500037', '500038', '500039', '500040',
        '500041', '500042', '500043', '500044', '500045', '500046', '500047', '500048', '500049', '500050',
        '500051', '500052', '500053', '500054', '500055', '500056', '500057', '500058', '500059', '500060',
        '500061', '500062', '500063', '500064', '500065', '500066', '500067', '500068', '500069', '500070',
        '500071', '500072', '500073', '500074', '500075', '500076', '500077', '500078', '500079', '500080',
        '500081', '500082', '500083', '500084', '500085', '500086', '500087', '500088', '500089', '500090'
      ],
      'Warangal': ['506001', '506002', '506003', '506004', '506005', '506006', '506007', '506008', '506009', '506010'],
      'Nizamabad': ['503001', '503002', '503003', '503004', '503005', '503006', '503007', '503008', '503009', '503010'],
      'Karimnagar': ['505001', '505002', '505003', '505004', '505005', '505006', '505007', '505008', '505009', '505010'],
    };


    stateCityPostalCodes['Andhra Pradesh'] = {
      'Visakhapatnam': ['530001', '530002', '530003'],
      'Vijayawada': ['520001', '520002', '520003'],
      'Guntur': ['522001', '522002'],
    };

    stateCityPostalCodes['Arunachal Pradesh'] = {
      'Itanagar': ['791111', '791112'],
    };

    stateCityPostalCodes['Assam'] = {
      'Guwahati': ['781001', '781002', '781003'],
      'Dibrugarh': ['786001', '786002'],
    };

    stateCityPostalCodes['Bihar'] = {
      'Patna': ['800001', '800002', '800003'],
      'Gaya': ['823001', '823002'],
    };

    stateCityPostalCodes['Chhattisgarh'] = {
      'Raipur': ['492001', '492002'],
      'Bilaspur': ['495001', '495002'],
    };

    stateCityPostalCodes['Goa'] = {
      'Panaji': ['403001', '403002'],
      'Margao': ['403601', '403602'],
    };

    stateCityPostalCodes['Haryana'] = {
      'Gurgaon': ['122001', '122002'],
      'Faridabad': ['121001', '121002'],
    };

    stateCityPostalCodes['Himachal Pradesh'] = {
      'Shimla': ['171001', '171002'],
    };

    stateCityPostalCodes['Jharkhand'] = {
      'Ranchi': ['834001', '834002'],
    };

    stateCityPostalCodes['Kerala'] = {
      'Thiruvananthapuram': ['695001', '695002'],
      'Kochi': ['682001', '682002'],
    };

    stateCityPostalCodes['Madhya Pradesh'] = {
      'Bhopal': ['462001', '462002'],
      'Indore': ['452001', '452002'],
    };

    stateCityPostalCodes['Manipur'] = {
      'Imphal': ['795001', '795002'],
    };

    stateCityPostalCodes['Meghalaya'] = {
      'Shillong': ['793001', '793002'],
    };

    stateCityPostalCodes['Mizoram'] = {
      'Aizawl': ['796001', '796002'],
    };

    stateCityPostalCodes['Nagaland'] = {
      'Kohima': ['797001', '797002'],
    };

    stateCityPostalCodes['Odisha'] = {
      'Bhubaneswar': ['751001', '751002'],
      'Cuttack': ['753001', '753002'],
    };

    stateCityPostalCodes['Punjab'] = {
      'Chandigarh': ['160017', '160018'],
      'Ludhiana': ['141001', '141002'],
    };

    stateCityPostalCodes['Rajasthan'] = {
      'Jaipur': ['302001', '302002'],
      'Jodhpur': ['342001', '342002'],
    };

    stateCityPostalCodes['Sikkim'] = {
      'Gangtok': ['737101', '737102'],
    };

    stateCityPostalCodes['Tripura'] = {
      'Agartala': ['799001', '799002'],
    };

    stateCityPostalCodes['Uttar Pradesh'] = {
      'Lucknow': ['226001', '226002'],
      'Noida': ['201301', '201302'],
    };

    stateCityPostalCodes['Uttarakhand'] = {
      'Dehradun': ['248001', '248002'],
    };

    stateCityPostalCodes['West Bengal'] = {
      'Kolkata': ['700001', '700002', '700003'],
    };

    stateCityPostalCodes['Andaman and Nicobar Islands'] = {
      'Port Blair': ['744101', '744102'],
    };

    stateCityPostalCodes['Chandigarh'] = {
      'Chandigarh': ['160017', '160018'],
    };

    stateCityPostalCodes['Dadra and Nagar Haveli and Daman and Diu'] = {
      'Daman': ['396210', '396215'],
      'Silvassa': ['396230', '396235'],
    };

    stateCityPostalCodes['Jammu and Kashmir'] = {
      'Srinagar': ['190001', '190002'],
      'Jammu': ['180001', '180002'],
    };

    stateCityPostalCodes['Ladakh'] = {
      'Leh': ['194101', '194102'],
    };

    stateCityPostalCodes['Lakshadweep'] = {
      'Kavaratti': ['682555'],
    };

    stateCityPostalCodes['Puducherry'] = {
      'Puducherry': ['605001', '605002'],
    };
    int totalPostalCodes = 0;

    for (final state in stateCityPostalCodes.keys) {
      final cities = stateCityPostalCodes[state]!;
      for (final city in cities.keys) {
        final postalCodes = cities[city]!;
        for (final postalCode in postalCodes) {
          postalCodeToLocation[postalCode] = {
            'state': state,
            'city': city,
          };
          totalPostalCodes++;
        }
      }
    }

    postalCodeToLocation.entries.take(5).forEach((entry) {
      print("  ${entry.key} => ${entry.value}");
    });
    final suratCodes = ['395001', '395002', '395003', '395004', '395005', '395006', '395007', '395008', '395009', '395010'];
    for (final code in suratCodes) {
      print("Postal code $code exists: ${postalCodeToLocation.containsKey(code)}");
    }
  }

  // void updatePostalCodesForProvince(String province) {
  //   if (province == 'Please choose one' || province.isEmpty) {
  //     postalCodes = ['Please choose one'];
  //   } else {
  //     postalCodes = ['Please choose one', ...provinceToPostalCodes[province] ?? []];
  //   }
  //   selectedPostalCode.value = '';
  // }

  void handleFinalSubmit() {

    if (kDebugMode) {
      print('=== Step 1 Data ===');
      print('Selling Status: $selectedSelling');
      print('Sources: $selectedSources');
      print('Revenue: $selectedRevenue');
      print('Industry: $selectedIndustry');

      print('=== Step 2 Data ===');
      print('Country: $selectedCountry');
      print('First Name: ${firstNameController.text}');
      print('Last Name: ${lastNameController.text}');
      print('Address: ${addressController.text}');
      print('City: ${selectedCity.value}');
      print('Province: ${selectedProvince.value}');
      // print('Postal Code: ${selectedPostalCode.value}'); // Commented - using postalCodeController instead
      print('Postal Code: ${postalCodeController.text}');

    }

  }

  final List<String> sellingOptions = ["I'm not selling products yet", "Just getting started", "Selling for 1-6 months", "Selling for 6+ months"];

  final List<String> sourceOptions = ['Instagram', 'Facebook', 'Personal Website', 'Others'];

  final List<String> revenueOptions = ['₹0 - ₹100', '₹100 - ₹1,000', '₹1,000 - ₹5,000', '₹5,000 - ₹10,000', '₹10,000+'];
  // final List<String> revenueOptions = ['\$0 - \$100', '\$100 - \$1,000', '\$1,000 - \$5,000', '\$5,000 - \$10,000', '\$10,000+'];

  final List<String> industryOptions = ['Trading', 'Agriculture', 'Livestock', 'Organic Farming', 'Dairy', 'Others'];

  bool validateAndUpdateLocation(String postalCode) {
    if (postalCode.length != 6) {
      return false;
    }

    final location = postalCodeToLocation[postalCode];
    if (location != null) {
      selectedProvince.value = location['state'] ?? '';

      updateCitiesForProvince(location['state'] ?? '');

      selectedCity.value = location['city'] ?? '';

      return true;
    }

    return false;
  }

  bool isValidPostalCode(String postalCode) {
    if (postalCode.length != 6) {
      return false;
    }
    return postalCodeToLocation.containsKey(postalCode);
  }

  final List<String> countries = ['United States', 'Canada', 'United Kingdom', 'Australia', 'India', 'Others'];

  final List<String> provinces = [
    'Please choose one',
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Assam',
    'Bihar',
    'Chhattisgarh',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jharkhand',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Punjab',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
    'Andaman and Nicobar Islands',
    'Chandigarh',
    'Dadra and Nagar Haveli and Daman and Diu',
    'Delhi',
    'Jammu and Kashmir',
    'Ladakh',
    'Lakshadweep',
    'Puducherry'
  ];


  final Map<String, List<String>> provinceToCities = {
    'Andhra Pradesh': ['Please choose one', 'Visakhapatnam', 'Vijayawada', 'Guntur', 'Nellore', 'Kurnool', 'Rajahmundry', 'Tirupati', 'Kakinada', 'Anantapur', 'Eluru', 'Ongole', 'Nizamabad', 'Warangal', 'Khammam'],
    'Arunachal Pradesh': ['Please choose one', 'Itanagar', 'Tawang', 'Ziro', 'Pasighat', 'Bomdila', 'Tezpur', 'Along', 'Daporijo', 'Anini', 'Yingkiong', 'Khonsa'],
    'Assam': ['Please choose one', 'Guwahati', 'Silchar', 'Dibrugarh', 'Jorhat', 'Nagaon', 'Tezpur', 'Goalpara', 'Karimganj', 'Sivasagar', 'Lakhimpur', 'Barpeta', 'Dhubri', 'Bongaigaon', 'Diphu'],
    'Bihar': ['Please choose one', 'Patna', 'Gaya', 'Bhagalpur', 'Muzaffarpur', 'Purnia', 'Darbhanga', 'Bihar Sharif', 'Arrah', 'Begusarai', 'Katihar', 'Munger', 'Chhapra', 'Danapur', 'Sasaram'],
    'Chhattisgarh': ['Please choose one', 'Raipur', 'Bhilai', 'Bilaspur', 'Durg', 'Korba', 'Rajnandgaon', 'Raigarh', 'Ambikapur', 'Dhamtari', 'Jagdalpur', 'Champa', 'Mahasamund', 'Bhatapara', 'Saraipali'],
    'Goa': ['Please choose one', 'Panaji', 'Margao', 'Vasco da Gama', 'Mapusa', 'Ponda', 'Bicholim', 'Curchorem', 'Sanquelim', 'Cortalim', 'Quepem', 'Sanguem', 'Canacona', 'Dabolim', 'Aldona'],
    'Gujarat': ['Please choose one', 'Ahmedabad', 'Surat', 'Vadodara', 'Rajkot', 'Bhavnagar', 'Jamnagar', 'Junagadh', 'Gandhinagar', 'Anand', 'Bharuch', 'Mehsana', 'Patan', 'Banaskantha', 'Sabarkantha', 'Kheda', 'Navsari', 'Valsad', 'Amreli', 'Surendranagar', 'Kutch', 'Porbandar', 'Dahod', 'Panchmahal', 'Narmada', 'Tapi', 'Dang', 'Gir Somnath', 'Devbhoomi Dwarka', 'Morbi', 'Botad', 'Chhota Udaipur', 'Mahisagar', 'Aravalli'],
    'Haryana': ['Please choose one', 'Gurugram', 'Faridabad', 'Panipat', 'Ambala', 'Karnal', 'Sonipat', 'Rohtak', 'Hisar', 'Bhiwani', 'Sirsa', 'Bahadurgarh', 'Jind', 'Yamunanagar', 'Palwal', 'Rewari', 'Kaithal', 'Kurukshetra', 'Narnaul', 'Fatehabad', 'Charkhi Dadri'],
    'Himachal Pradesh': ['Please choose one', 'Shimla', 'Solan', 'Dharamshala', 'Mandi', 'Baddi', 'Sundernagar', 'Kullu', 'Chamba', 'Una', 'Bilaspur', 'Hamirpur', 'Kangra', 'Kinnaur', 'Lahaul and Spiti', 'Sirmaur'],
    'Jharkhand': ['Please choose one', 'Ranchi', 'Jamshedpur', 'Dhanbad', 'Bokaro', 'Deoghar', 'Phusro', 'Hazaribagh', 'Giridih', 'Ramgarh', 'Medininagar', 'Chaibasa', 'Jhumri Tilaiya', 'Saraikela', 'Musabani'],
    'Karnataka': ['Please choose one', 'Bengaluru', 'Mysuru', 'Hubballi', 'Mangaluru', 'Belagavi', 'Gulbarga', 'Davanagere', 'Ballari', 'Bidar', 'Raichur', 'Shivamogga', 'Tumakuru', 'Kolar', 'Udupi', 'Chikkamagaluru', 'Hassan', 'Mandya', 'Chitradurga', 'Ramanagara', 'Chikballapur', 'Vijayapura', 'Bagalkot', 'Gadag', 'Koppal', 'Uttara Kannada', 'Dakshina Kannada', 'Uttara Kannada'],
    'Kerala': ['Please choose one', 'Thiruvananthapuram', 'Kochi', 'Kozhikode', 'Thrissur', 'Kollam', 'Palakkad', 'Alappuzha', 'Malappuram', 'Kannur', 'Kasaragod', 'Kottayam', 'Idukki', 'Ernakulam', 'Pathanamthitta', 'Wayanad'],
    'Madhya Pradesh': ['Please choose one', 'Bhopal', 'Indore', 'Gwalior', 'Jabalpur', 'Ujjain', 'Sagar', 'Ratlam', 'Satna', 'Murwara', 'Morena', 'Singrauli', 'Rewa', 'Vidisha', 'Guna', 'Ashoknagar', 'Mandsaur', 'Neemuch', 'Sehore', 'Betul', 'Damoh', 'Panna', 'Chhatarpur', 'Tikamgarh', 'Khargone', 'Khandwa', 'Burhanpur', 'Raisen', 'Rajgarh', 'Shivpuri', 'Vidisha', 'Sheopur', 'Alirajpur', 'Anuppur', 'Dindori', 'Harda', 'Hoshangabad'],
    'Maharashtra': ['Please choose one', 'Mumbai', 'Pune', 'Nagpur', 'Thane', 'Nashik', 'Aurangabad', 'Solapur', 'Amravati', 'Navi Mumbai', 'Kolhapur', 'Sangli', 'Malegaon', 'Akola', 'Latur', 'Dhule', 'Ahmednagar', 'Chandrapur', 'Parbhani', 'Ichalkaranji', 'Jalgaon', 'Ambarnath', 'Bhiwandi', 'Nanded', 'Wardha', 'Latur', 'Panvel', 'Yavatmal', 'Achalpur', 'Osmanabad', 'Ratnagiri', 'Bhusawal', 'Parbhani', 'Satara', 'Beed', 'Jalna', 'Gondia', 'Washim', 'Hingoli', 'Palghar'],
    'Manipur': ['Please choose one', 'Imphal', 'Thoubal', 'Kakching', 'Lilong', 'Mayang Imphal', 'Bishnupur', 'Churachandpur', 'Ukhrul', 'Senapati', 'Tamenglong', 'Noney', 'Kamjong', 'Tengnoupal', 'Pherzawl', 'Jiribam'],
    'Meghalaya': ['Please choose one', 'Shillong', 'Tura', 'Nongstoin', 'Baghmara', 'Jowai', 'Nongpoh', 'Mawsynram', 'Resubelpara', 'Khliehriat', 'Amlarem', 'Mairang', 'Mawkyrwat', 'Mawphlang', 'Mawsram'],
    'Mizoram': ['Please choose one', 'Aizawl', 'Lunglei', 'Champhai', 'Serchhip', 'Lawngtlai', 'Saiha', 'Mamit', 'Kolasib', 'Saitual', 'Hnahthial', 'Khawzawl', 'Thenzawl', 'Tlabung', 'Vanghmun'],
    'Nagaland': ['Please choose one', 'Kohima', 'Dimapur', 'Mokokchung', 'Tuensang', 'Wokha', 'Zunheboto', 'Phek', 'Kiphire', 'Longleng', 'Mon', 'Peren', 'Tseminyu', 'Niuland', 'Chumoukedima', 'Shamator'],
    'Odisha': ['Please choose one', 'Bhubaneswar', 'Cuttack', 'Rourkela', 'Berhampur', 'Sambalpur', 'Puri', 'Balasore', 'Bhadrak', 'Baripada', 'Jharsuguda', 'Cuttack', 'Dhenkanal', 'Angul', 'Kendrapara', 'Jagatsinghpur', 'Nayagarh', 'Khordha', 'Ganjam', 'Kandhamal', 'Boudh', 'Sonepur', 'Bargarh', 'Sundergarh', 'Deogarh', 'Nuapada', 'Malkangiri', 'Rayagada', 'Koraput', 'Nabarangapur'],
    'Punjab': ['Please choose one', 'Ludhiana', 'Amritsar', 'Jalandhar', 'Patiala', 'Bathinda', 'Mohali', 'Firozpur', 'Pathankot', 'Hoshiarpur', 'Batala', 'Moga', 'Kapurthala', 'Sangrur', 'Faridkot', 'Muktsar', 'Fazilka', 'Gurdaspur', 'Rupnagar', 'Barnala', 'Mansa', 'Sahibzada Ajit Singh Nagar', 'Tarn Taran'],
    'Rajasthan': ['Please choose one', 'Jaipur', 'Jodhpur', 'Kota', 'Bikaner', 'Udaipur', 'Ajmer', 'Bhilwara', 'Alwar', 'Bharatpur', 'Sikar', 'Pali', 'Churu', 'Ganganagar', 'Hanumangarh', 'Barmer', 'Bundi', 'Nagaur', 'Rajsamand', 'Dausa', 'Dholpur', 'Karauli', 'Sawai Madhopur', 'Tonk', 'Jhunjhunu', 'Chittorgarh', 'Baran', 'Pratapgarh', 'Dungarpur', 'Sirohi', 'Jaisalmer'],
    'Sikkim': ['Please choose one', 'Gangtok', 'Namchi', 'Mangan', 'Gyalshing', 'Rangpo', 'Singtam', 'Jorethang', 'Pakyong', 'Ravangla', 'Lachen', 'Lachung', 'Yuksom', 'Pelling', 'Rangpo'],
    'Tamil Nadu': ['Please choose one', 'Chennai', 'Coimbatore', 'Madurai', 'Tiruchirappalli', 'Salem', 'Tiruppur', 'Erode', 'Tirunelveli', 'Vellore', 'Thoothukudi', 'Dindigul', 'Thanjavur', 'Ranipet', 'Sivakasi', 'Karur', 'Kanchipuram', 'Udhagamandalam', 'Kumbakonam', 'Nagercoil', 'Hosur', 'Pollachi', 'Rajapalayam', 'Tiruvannamalai', 'Neyveli', 'Vaniyambadi', 'Tiruchengode', 'Pondicherry', 'Vellore', 'Kanchipuram', 'Tiruppur', 'Erode', 'Salem', 'Coimbatore', 'Madurai', 'Tirunelveli', 'Thoothukudi', 'Dindigul', 'Thanjavur', 'Nagapattinam', 'Karaikal', 'Tiruvarur', 'Perambalur', 'Ariyalur', 'Cuddalore', 'Villupuram', 'Krishnagiri', 'Dharmapuri', 'Tirupathur', 'Ranipet', 'Tiruvallur', 'Chengalpattu', 'Kanchipuram', 'Chennai', 'Chengalpattu', 'Tiruvallur', 'Kanchipuram', 'Vellore', 'Ranipet', 'Tirupathur', 'Krishnagiri', 'Dharmapuri', 'Salem', 'Erode', 'Namakkal', 'Karur', 'Tiruppur', 'Coimbatore', 'Nilgiris', 'Madurai', 'Theni', 'Dindigul', 'Ramanathapuram', 'Tirunelveli', 'Thoothukudi', 'Virudhunagar', 'Sivaganga', 'Madurai', 'Tiruchirappalli', 'Perambalur', 'Ariyalur', 'Cuddalore', 'Villupuram', 'Kallakurichi', 'Tirupathur', 'Vellore', 'Ranipet', 'Tiruvannamalai', 'Krishnagiri', 'Dharmapuri', 'Salem', 'Erode', 'Namakkal', 'Karur', 'Tiruppur', 'Coimbatore', 'The Nilgiris', 'Madurai', 'Theni', 'Dindigul', 'Ramanathapuram', 'Tirunelveli', 'Thoothukudi', 'Virudhunagar', 'Sivaganga', 'Madurai', 'Tiruchirappalli', 'Perambalur', 'Ariyalur', 'Cuddalore', 'Villupuram', 'Kallakurichi', 'Tirupathur', 'Vellore', 'Ranipet', 'Tiruvannamalai', 'Krishnagiri', 'Dharmapuri'],
    'Telangana': ['Please choose one', 'Hyderabad', 'Warangal', 'Nizamabad', 'Karimnagar', 'Khammam', 'Ramagundam', 'Mahabubnagar', 'Nalgonda', 'Siddipet', 'Suryapet', 'Miryalaguda', 'Adilabad', 'Mancherial', 'Bhongir', 'Jagtial', 'Kamareddy', 'Medak', 'Sangareddy', 'Vikarabad', 'Narayanpet', 'Wanaparthy', 'Jangaon', 'Yadadri', 'Peddapalli', 'Jayashankar', 'Mulugu', 'Nagarkurnool', 'Kumuram Bheem', 'Asifabad', 'Mancherial', 'Bhadradri', 'Jagtial', 'Kamareddy', 'Medak', 'Sangareddy', 'Siddipet', 'Yadadri', 'Jangaon', 'Warangal', 'Mahabubabad', 'Khammam', 'Bhadradri', 'Kothagudem', 'Jagtial', 'Peddapalli', 'Karimnagar', 'Rajanna', 'Siricilla', 'Nizamabad', 'Kamareddy', 'Medak', 'Sangareddy', 'Vikarabad', 'Ranga Reddy', 'Hyderabad', 'Medchal', 'Malkajgiri'],
    'Tripura': ['Please choose one', 'Agartala', 'Udaipur', 'Dharmanagar', 'Kailashahar', 'Belonia', 'Khowai', 'Teliamura', 'Sepahijala', 'Gomati', 'North Tripura', 'South Tripura', 'West Tripura', 'Unakoti'],
    'Uttar Pradesh': ['Please choose one', 'Lucknow', 'Kanpur', 'Ghaziabad', 'Agra', 'Varanasi', 'Meerut', 'Allahabad', 'Bareilly', 'Aligarh', 'Moradabad', 'Saharanpur', 'Gorakhpur', 'Noida', 'Jhansi', 'Mathura', 'Firozabad', 'Auraiya', 'Mau', 'Sultanpur', 'Fatehpur', 'Etawah', 'Kanpur Dehat', 'Barabanki', 'Rae Bareli', 'Sitapur', 'Hardoi', 'Lakhimpur Kheri', 'Pilibhit', 'Shahjahanpur', 'Badaun', 'Bijnor', 'Amroha', 'Hapur', 'Bulandshahr', 'Baghpat', 'Gautam Buddha Nagar', 'Ghaziabad', 'Meerut', 'Muzaffarnagar', 'Saharanpur', 'Shamli', 'Kashipur', 'Rampur', 'Bareilly', 'Pilibhit', 'Shahjahanpur', 'Hardoi', 'Sitapur', 'Lakhimpur Kheri', 'Bahraich', 'Gonda', 'Balarampur', 'Shrawasti', 'Barabanki', 'Rae Bareli', 'Amethi', 'Kaushambi', 'Chitrakoot', 'Banda', 'Hamirpur', 'Mahoba', 'Jalaun', 'Jhansi', 'Lalitpur', 'Etah', 'Mainpuri', 'Farrukhabad', 'Kannauj', 'Kanpur Dehat', 'Kanpur Nagar', 'Unnao', 'Lucknow', 'Barabanki', 'Faizabad', 'Ambedkar Nagar', 'Sultanpur', 'Pratapgarh', 'Jaunpur', 'Ghazipur', 'Mau', 'Azamgarh', 'Ballia', 'Gorakhpur', 'Deoria', 'Basti', 'Siddharthnagar', 'Bahraich', 'Shrawasti', 'Balrampur', 'Gonda'],
    'Uttarakhand': ['Please choose one', 'Dehradun', 'Haridwar', 'Roorkee', 'Haldwani', 'Rishikesh', 'Kashipur', 'Rudrapur', 'Kashipur', 'Nainital', 'Mussoorie', 'Pithoragarh', 'Bageshwar', 'Champawat', 'Udham Singh Nagar', 'Chamoli', 'Pauri Garhwal', 'Tehri Garhwal', 'Uttarkashi', 'Almora', 'Nainital'],
    'West Bengal': ['Please choose one', 'Kolkata', 'Howrah', 'Durgapur', 'Siliguri', 'Asansol', 'Bardhaman', 'Malda', 'Midnapore', 'Kharagpur', 'Haldia', 'Baharampur', 'Berhampore', 'Krishnanagar', 'Nabadwip', 'Bolpur', 'Santipur', 'Dhaniakhali', 'Memari', 'Purbasthali', 'Kalna', 'Katwa', 'Nabadwip', 'Krishnanagar', 'Bangaon', 'Barasat', 'Basirhat', 'Diamond Harbour', 'Budge Budge', 'Uttarpara', 'Serampore', 'Chandannagar', 'Hooghly', 'Arambagh', 'Guskara', 'Burdwan', 'Durgapur', 'Asansol', 'Raniganj', 'Jamuria', 'Kulti', 'Chittaranjan', 'Jhargram', 'Kharagpur', 'Medinipur', 'Panskura', 'Tamluk', 'Haldia', 'Contai', 'Egra', 'Digha', 'Purulia', 'Bankura', 'Bishnupur', 'Jhargram', 'Paschim Medinipur', 'Purba Medinipur', 'Jhargram', 'Kalimpong', 'Darjeeling', 'Kurseong', 'Mirik', 'Siliguri', 'Cooch Behar', 'Alipurduar', 'Jalpaiguri', 'Uttar Dinajpur', 'Dakshin Dinajpur', 'Malda', 'Murshidabad', 'Nadia', 'North 24 Parganas', 'South 24 Parganas', 'Kolkata'],
    'Andaman and Nicobar Islands': ['Please choose one', 'Port Blair', 'Garacharma', 'Bamboo Flat', 'Wandoor', 'Long Island', 'Havelock Island', 'Neil Island', 'Diglipur', 'Mayabunder', 'Rangat', 'Little Andaman', 'Car Nicobar', 'Great Nicobar'],
    'Chandigarh': ['Please choose one', 'Chandigarh', 'Sector 1', 'Sector 2', 'Sector 3', 'Sector 4', 'Sector 5', 'Sector 6', 'Sector 7', 'Sector 8', 'Sector 9', 'Sector 10', 'Sector 11', 'Sector 12', 'Sector 13', 'Sector 14', 'Sector 15', 'Sector 16', 'Sector 17', 'Sector 18', 'Sector 19', 'Sector 20', 'Sector 21', 'Sector 22', 'Sector 23', 'Sector 24', 'Sector 25', 'Sector 26', 'Sector 27', 'Sector 28', 'Sector 29', 'Sector 30', 'Sector 31', 'Sector 32', 'Sector 33', 'Sector 34', 'Sector 35', 'Sector 36', 'Sector 37', 'Sector 38', 'Sector 39', 'Sector 40', 'Sector 41', 'Sector 42', 'Sector 43', 'Sector 44', 'Sector 45', 'Sector 46', 'Sector 47', 'Sector 48', 'Sector 49', 'Sector 50'],
    'Dadra and Nagar Haveli and Daman and Diu': ['Please choose one', 'Silvassa', 'Daman', 'Diu', 'Vapi', 'Union Territory', 'Dadra', 'Nagar Haveli'],
    'Delhi': ['Please choose one', 'New Delhi', 'Old Delhi', 'North Delhi', 'South Delhi', 'East Delhi', 'West Delhi', 'Central Delhi', 'North East Delhi', 'North West Delhi', 'South West Delhi', 'South East Delhi', 'Shahdara', 'Rohini', 'Dwarka', 'Pitampura', 'Janakpuri', 'Lajpat Nagar', 'Greater Kailash', 'Hauz Khas', 'Green Park', 'Saket', 'Vasant Kunj', 'Karol Bagh', 'Chandni Chowk', 'Paharganj', 'Connaught Place', 'Rajouri Garden', 'Kalkaji', 'Laxmi Nagar', 'Mayur Vihar', 'Patel Nagar', 'Rajendra Place', 'Defence Colony', 'Greater Kailash', 'South Extension', 'Khan Market', 'Jor Bagh', 'Golf Links', 'Chanakyapuri', 'Diplomatic Enclave'],
    'Jammu and Kashmir': ['Please choose one', 'Srinagar', 'Jammu', 'Anantnag', 'Baramulla', 'Sopore', 'Kupwara', 'Pulwama', 'Budgam', 'Ganderbal', 'Shopian', 'Kulgam', 'Reasi', 'Rajouri', 'Poonch', 'Doda', 'Kishtwar', 'Ramban', 'Udhampur', 'Kathua', 'Samba', 'Leh', 'Kargil'],
    'Ladakh': ['Please choose one', 'Leh', 'Kargil', 'Nubra', 'Zanskar', 'Changthang', 'Sham Valley', 'Khardung La', 'Pangong', 'Tso Moriri', 'Ladakh', 'Nubra Valley', 'Zanskar Valley'],
    'Lakshadweep': ['Please choose one', 'Kavaratti', 'Agatti', 'Bangaram', 'Kadmat', 'Kalpeni', 'Minicoy', 'Andrott', 'Amini', 'Chetlat', 'Bitra', 'Kiltan'],
    'Puducherry': ['Please choose one', 'Puducherry', 'Karaikal', 'Mahe', 'Yanam', 'Auroville', 'Pondicherry', 'Ousteri', 'Bahour', 'Villianur', 'Mannadipet', 'Ariyankuppam', 'Nettapakkam', 'Embalam', 'Thirubuvanai', 'Mudaliarpet', 'Lawspet', 'Orleanpet', 'Muthialpet', 'Vazhaikulam'],
  };

  var cities = <String>['Please choose one'].obs;

  void updateCitiesForProvince(String province) {
    if (province == 'Please choose one' || province.isEmpty) {
      cities.value = ['Please choose one'];
    } else {
      cities.value = provinceToCities[province] ?? ['Please choose one'];
    }

    selectedCity.value = 'Please choose one';
  }

  var isOnboardingStep1 = false.obs;
  var   isOnboardingStep2 = false.obs;


  /// N. 04/07
  void submitOnboardingStep1(BuildContext context, VoidCallback onSuccessNextStep) {
    isOnboardingStep1(true);

    ApiClient().postRequest(
      url: ApiConstant.fOnboardingStep1,
      body: {
        ApiParams.sellingStatus: selectedSelling,
        ApiParams.heardFrom: selectedSources,
        ApiParams.incomeRange: selectedRevenue,
        ApiParams.industry: selectedIndustry,
      },
      listener: CommonApiResponseListener(
        onErrorCallback: (error, code) {
          isOnboardingStep1(false);
          print("Step 1 API Error: $error");
          Constant().showCommonSnackBar(message: error,isError: true);
        },
        onSuccessCallback: (data) {
          isOnboardingStep1(false);
          print("Step 1 API Success: $data");

          String message = "";
          if (data is Map && data['message'] != null) {
            message = data['message'];
          } else {
            message = " 1 ${AppTexts.submittedSuccessfully}";
          }
          Constant().showCommonSnackBar(message: message);

          onSuccessNextStep();
        },
      ),
    );
  }

  void submitOnboardingStep2(BuildContext context, VoidCallback onSuccessNextStep) {
    final postalCode = postalCodeController.text.trim();
    if (postalCodeToLocation.isEmpty) {
      print("postalCodeToLocation is empty, forcing initialization...");
      _initializePostalCodeMapping();
    }
    if (postalCode.isEmpty) {
      Constant().showCommonSnackBar(message: "Please enter postal code", isError: true);
      return;
    }

    if (postalCode.length != 6) {
      Constant().showCommonSnackBar(message: "Please enter a valid 6-digit postal code", isError: true);
      return;
    }
    if (firstNameController.text.trim().isEmpty) {
      Constant().showCommonSnackBar(message: "Please enter first name", isError: true);
      return;
    }

    if (lastNameController.text.trim().isEmpty) {
      Constant().showCommonSnackBar(message: "Please enter last name", isError: true);
      return;
    }

    if (addressController.text.trim().isEmpty) {
      Constant().showCommonSnackBar(message: "Please enter address", isError: true);
      return;
    }

    if (selectedProvince.value.isEmpty || selectedProvince.value == 'Please choose one') {
      Constant().showCommonSnackBar(message: "Please select province", isError: true);
      return;
    }

    if (selectedCity.value.isEmpty || selectedCity.value == 'Please choose one') {
      Constant().showCommonSnackBar(message: "Please select city", isError: true);
      return;
    }
    final sampleKeys = postalCodeToLocation.keys.take(10).toList();
    if (postalCodeToLocation.containsKey(postalCode)) {
      print("Location data: ${postalCodeToLocation[postalCode]}");
    } else {
      print("✗ Postal code NOT found in mapping!");
    }

    if (!isValidPostalCode(postalCode)) {
      Constant().showCommonSnackBar(
          message: "Postal code $postalCode not found in our records. Please enter a valid postal code for ${selectedCity.value}, ${selectedProvince.value}.",
          isError: true
      );
      return;
    }
    final location = postalCodeToLocation[postalCode];
    if (location == null) {
      Constant().showCommonSnackBar(
          message: "Postal code $postalCode not found in our records.",
          isError: true
      );
      return;
    }

    final expectedState = location['state'] ?? '';
    final expectedCity = location['city'] ?? '';
    if (selectedProvince.value != expectedState) {
      Constant().showCommonSnackBar(
          message: "Postal code $postalCode belongs to $expectedState, not ${selectedProvince.value}. Please select the correct state.",
          isError: true
      );
      return;
    }

    if (selectedCity.value != expectedCity) {
      Constant().showCommonSnackBar(
          message: "Postal code $postalCode belongs to $expectedCity, $expectedState. Please select the correct city.",
          isError: true
      );
      return;
    }
    isOnboardingStep2(true);

    ApiClient().postRequest(
      url: "${ApiConstant.baseUrl}${ApiParams.profile}/${ApiParams.onboardingStep2}",
      body: {
        ApiParams.country: selectedCountry,
        ApiParams.firstName: firstNameController.text.trim(),
        ApiParams.lastName: lastNameController.text.trim(),
        ApiParams.addresses: [
          {
            ApiParams.country: selectedCountry,
            ApiParams.address: addressController.text.trim(),
            ApiParams.city: selectedCity.value,
            ApiParams.province: selectedProvince.value,
            ApiParams.postalCode: postalCode,
          }
        ],
        ApiParams.city: selectedCity.value,
        ApiParams.province: selectedProvince.value,
        ApiParams.postalCode: postalCode,
      },
      listener: CommonApiResponseListener(
        onErrorCallback: (error, code) {
          isOnboardingStep2(false);
          print("Step 2 API Error: $error");
          Constant().showCommonSnackBar(message: error, isError: true);
        },
        onSuccessCallback: (data) {
          isOnboardingStep2(false);
          print("Step 2 API Success: $data");

          String message = "";
          if (data is Map && data['message'] != null) {
            message = data['message'];
          } else {
            message = AppTexts.step2SubmittedSuccessfully;
          }

          Constant().showCommonSnackBar(message: message);
          onSuccessNextStep();
        },
      ),
    );
  }

}
