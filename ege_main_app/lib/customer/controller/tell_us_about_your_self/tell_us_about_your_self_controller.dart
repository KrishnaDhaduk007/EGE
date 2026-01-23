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
  String selectedCountry = 'United States';
  // TextEditingController firstNameController = TextEditingController(text: 'EGE');
  // TextEditingController lastNameController = TextEditingController(text: 'Admin');
  // TextEditingController addressController = TextEditingController(text: '6258 Washington Ave, Manchester, Kentucky 39495');
  // TextEditingController cityController = TextEditingController(text: 'Washington');
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  var selectedProvince = ''.obs;
  var selectedCity = ''.obs;
  // var selectedPostalCode = ''.obs; // Commented - using postalCodeController instead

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
  // Commented - No longer needed with text field input
  // final Map<String, List<String>> provinceToPostalCodes = {
  //   'Ahmedabad': ['380001', '380002', '380004', '380005', '380006', '380007', '380008', '380009', '380013', '380015'],
  //   'Surat': ['395001', '395002', '395003', '395004', '395005', '395006', '395007', '395008', '395009', '395010'],
  //   'Vadodara': ['390001', '390002', '390003', '390004', '390005', '390006', '390007', '390008', '390009', '390010'],
  //   'Rajkot': ['360001', '360002', '360003', '360004', '360005', '360006', '360007', '360008', '360009', '360010'],
  //   'Bhavnagar': ['364001', '364002', '364003', '364004', '364005', '364006', '364007', '364008', '364009', '364010'],
  //   'Jamnagar': ['361001', '361002', '361003', '361004', '361005', '361006', '361007', '361008', '361009', '361010'],
  //   'Junagadh': ['362001', '362002', '362003', '362004', '362005', '362006', '362007', '362008', '362009', '362010'],
  //   'Gandhinagar': ['382001', '382002', '382003', '382004', '382005', '382006', '382007', '382008', '382009', '382010'],
  //   'Anand': ['388001', '388002', '388003', '388120', '388121', '388130', '388140', '388150', '388160', '388170'],
  //   'Bharuch': ['392001', '392002', '392003', '392004', '392005', '392011', '392012', '392015', '392020', '392025'],
  //   'Mehsana': ['384001', '384002', '384003', '384004', '384005', '384006', '384007', '384008', '384009', '384010'],
  //   'Patan': ['384265', '384266', '384270', '384275', '384280', '384285', '384290', '384295', '384305', '384315'],
  //   'Banaskantha': ['385001', '385002', '385003', '385004', '385005', '385010', '385011', '385020', '385030', '385040'],
  //   'Sabarkantha': ['383001', '383002', '383003', '383010', '383020', '383030', '383110', '383120', '383205', '383210'],
  //   'Kheda': ['387001', '387002', '387003', '387004', '387005', '387010', '387020', '387030', '387110', '387120'],
  //   'Navsari': ['396001', '396002', '396003', '396004', '396005', '396006', '396007', '396008', '396009', '396010'],
  //   'Valsad': ['396001', '396002', '396003', '396004', '396005', '396006', '396007', '396008', '396009', '396010'],
  //   'Amreli': ['365601', '365602', '365603', '365610', '365620', '365630', '365640', '365650', '365660', '365670'],
  //   'Surendranagar': ['363001', '363002', '363003', '363004', '363005', '363010', '363020', '363030', '363040', '363050'],
  //   'Kutch': ['370001', '370002', '370003', '370004', '370005', '370010', '370015', '370020', '370030', '370040'],
  //   'Porbandar': ['360575', '360576', '360577', '360578', '360579', '360580', '360585', '360590', '360595', '360600'],
  //   'Dahod': ['389151', '389152', '389153', '389154', '389155', '389160', '389170', '389180', '389190', '389210'],
  //   'Panchmahal': ['389001', '389002', '389003', '389004', '389005', '389010', '389015', '389020', '389025', '389030'],
  //   'Narmada': ['393001', '393002', '393003', '393010', '393020', '393030', '393040', '393050', '393110', '393120'],
  //   'Tapi': ['394001', '394002', '394003', '394010', '394020', '394030', '394040', '394050', '394060', '394070'],
  //   'Dang': ['394710', '394715', '394720', '394730', '394740', '394750', '394760', '394770', '394780', '394790'],
  //   'Gir Somnath': ['362001', '362002', '362003', '362004', '362005', '362010', '362015', '362020', '362025', '362030'],
  //   'Devbhoomi Dwarka': ['361335', '361340', '361345', '361350', '361355', '361360', '361365', '361370', '361375', '361380'],
  //   'Morbi': ['363641', '363642', '363643', '363644', '363645', '363650', '363655', '363660', '363665', '363670'],
  //   'Botad': ['364710', '364715', '364720', '364730', '364740', '364750', '364760', '364770', '364780', '364790'],
  //   'Chhota Udaipur': ['391165', '391170', '391175', '391180', '391185', '391190', '391195', '391210', '391220', '391230'],
  //   'Mahisagar': ['389220', '389230', '389240', '389250', '389260', '389270', '389280', '389290', '389310', '389320'],
  //   'Aravalli': ['383215', '383220', '383225', '383230', '383235', '383240', '383245', '383250', '383255', '383260'],
  // };

  // List<String> postalCodes = ['Please choose one']; // Commented - No longer needed with text field input

  var isOnboardingStep1 = false.obs;
  var isOnboardingStep2 = false.obs;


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
          Constant().showCommonSnackBar(message: error);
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
            // "postalCode": selectedPostalCode.value,
            ApiParams.postalCode: postalCodeController.text.trim(), // New text field
          }
        ],
        ApiParams.city: selectedCity.value,
        ApiParams.province: selectedProvince.value,
        // "postalCode": selectedPostalCode.value, // Old dropdown code
        ApiParams.postalCode: postalCodeController.text.trim(), // New text field
      },
      listener: CommonApiResponseListener(
        onErrorCallback: (error, code) {
          isOnboardingStep2(false);

          print("Step 2 API Error: $error");
          Constant().showCommonSnackBar(message: error);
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


// void submitOnboardingStep1(BuildContext context, VoidCallback onSuccessNextStep) {
  //   ApiClient().postRequest(
  //     url: "${ApiConstant.baseUrl}profile/onboarding-step-1",
  //     body: {
  //       "sellingStatus": selectedSelling,
  //       "heardFrom": selectedSources,
  //       "incomeRange": selectedRevenue,
  //       "industry": selectedIndustry,
  //     },
  //     listener: CommonApiResponseListener(
  //       onErrorCallback: (error, code) {
  //         print("Step 1 API Error: $error");
  //         // ScaffoldMessenger.of(context).showSnackBar(
  //         //   SnackBar(content: Text("Failed to submit step 1: $error")),
  //         // );
  //
  //         Constant().showCommonSnackBar(message: error);
  //       },
  //       onSuccessCallback: (data) {
  //         print("Step 1 API Success: $data");
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(content: Text("Step 1 submitted successfully")),
  //         );
  //
  //         Constant().showCommonSnackBar(message: error);
  //
  //         onSuccessNextStep();
  //       },
  //     ),
  //   );
  // }
}
