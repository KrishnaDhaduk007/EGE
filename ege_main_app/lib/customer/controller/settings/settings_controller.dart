import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/models/settings/address/address_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  RxBool showClearButton = false.obs;
  RxBool isSearchFocused = false.obs;

  final RxInt selectedAddIndex = 0.obs;
  final RxBool isLoadingAddresses = false.obs;
  final RxList<GetAddressModel> addressList = <GetAddressModel>[].obs;
  final RxList<GetAddressModel> allAddressList = <GetAddressModel>[].obs;
  final RxList<GetAddressModel> filteredAddressList = <GetAddressModel>[].obs;
  final RxDouble selectedLatitude = 0.0.obs;
  final RxDouble selectedLongitude = 0.0.obs;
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
  final Map<String, Map<String, String>> postalCodeToLocation = {};
  final List<String> provinces = [
    'Please choose one', 'Andhra Pradesh', 'Arunachal Pradesh', 'Assam', 'Bihar', 'Chhattisgarh', 'Goa',
    'Gujarat', 'Haryana', 'Himachal Pradesh', 'Jharkhand', 'Karnataka', 'Kerala', 'Madhya Pradesh', 'Maharashtra', 'Manipur', 'Meghalaya', 'Mizoram', 'Nagaland', 'Odisha', 'Punjab', 'Rajasthan', 'Sikkim', 'Tamil Nadu',
    'Telangana', 'Tripura', 'Uttar Pradesh', 'Uttarakhand', 'West Bengal', 'Andaman and Nicobar Islands', 'Chandigarh', 'Dadra and Nagar Haveli and Daman and Diu', 'Delhi', 'Jammu and Kashmir', 'Ladakh', 'Lakshadweep', 'Puducherry'
  ];
  var cities = <String>['Please choose one'].obs;
  var selectedProvince = ''.obs;
  var selectedCity = ''.obs;

  void clearSearch() {
    searchController.clear();
    filteredAddressList.value = allAddressList;
    searchFocusNode.requestFocus();
  }

  void filterAddresses(String query) {
    if (query.isEmpty) {
      filteredAddressList.value = allAddressList;
    } else {
      filteredAddressList.value = allAddressList.where((address) {
        final searchLower = query.toLowerCase();
        return address.label.toLowerCase().contains(searchLower) ||
            address.address.toLowerCase().contains(searchLower) ||
            address.city.toLowerCase().contains(searchLower) ||
            address.province.toLowerCase().contains(searchLower) ||
            address.country.toLowerCase().contains(searchLower) ||
            address.phone.toLowerCase().contains(searchLower);
      }).toList();
    }
  }

  void getAddresses() {
    isLoadingAddresses.value = true;
    ApiClient().getRequest(
      url: ApiConstant.getAddresses,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isLoadingAddresses.value = false;
          final response = AddressListResponse.fromJson(data);
          allAddressList.value = response.addresses;
          filteredAddressList.value = response.addresses;
          addressList.value = response.addresses;
        },
        onErrorCallback: (message, statusCode) {
          isLoadingAddresses.value = false;
        },
      ),
    );
  }

  void addAddress() {
    if (fullNameController.text.isEmpty || addressController.text.isEmpty ||
        selectedCity.value.isEmpty || selectedProvince.value.isEmpty ||
        // cityController.text.isEmpty || stateNAController.text.isEmpty ||
        phoneController.text.isEmpty || pinCodeController.text.isEmpty) {
      Constant().showCommonSnackBar(message: AppTexts.pleaseFillAllRequiredFields, isError: true);
      return;
    }

    final pinCodeError = validatePinCode(pinCodeController.text);
    if (pinCodeError != null) {
      Constant().showCommonSnackBar(message: pinCodeError, isError: true);
      return;
    }

    isAddingAddress.value = true;
    ApiClient().postRequest(
      url: ApiConstant.addAddress,
      body: {
         ApiParams.type: "shipping",
         ApiParams.label: fullNameController.text.trim(),
         ApiParams.address: addressController.text.trim(),
         ApiParams.city: selectedCity.value.trim(),
         // ApiParams.city: cityController.text.trim(),
        ApiParams.province: selectedProvince.value.trim(),
         // ApiParams.province: stateNAController.text.trim(),
         ApiParams.postalCode: pinCodeController.text.trim(),
         // ApiParams.country: selectedCountry.value,
         ApiParams.phone: phoneController.text.trim(),
         ApiParams.latitude: selectedLatitude.value,
         ApiParams.longitude: selectedLongitude.value,
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isAddingAddress.value = false;
          Constant().showCommonSnackBar(message: AppTexts.addressAdded, isError: false,);
          clearAddressForm();
          getAddresses();
          Future.delayed(Duration(milliseconds: 500), () {
            Navigator.of(Get.context!).pop();
          });
        },
        onErrorCallback: (message, statusCode) {
          Constant().showCommonSnackBar(message: message, isError: false);
          isAddingAddress.value = false;
        },
        successMessage: '',
      ),
    );
  }

  void updateAddress() {
    if (selectedAddressForEdit.value == null) {
      Constant().showCommonSnackBar(message: AppTexts.noAddressSelectedForEditing, isError: true);
      return;
    }

    if (fullNameController.text.isEmpty || addressController.text.isEmpty ||
        selectedCity.value.isEmpty || selectedProvince.value.isEmpty ||
        // cityController.text.isEmpty || stateNAController.text.isEmpty ||
        pinCodeController.text.isEmpty) {
      Constant().showCommonSnackBar(message: AppTexts.pleaseFillAllRequiredFields, isError: true);
      return;
    }

    final pinCodeError = validatePinCode(pinCodeController.text);
    if (pinCodeError != null) {
      Constant().showCommonSnackBar(message: pinCodeError, isError: true);
      return;
    }

    isAddingAddress.value = true;
    ApiClient().putRequest(
      url: ApiConstant.updateAddress(selectedAddressForEdit.value!.id),
      body: {
        ApiParams.label: fullNameController.text.trim(),
        ApiParams.address: addressController.text.trim(),
        ApiParams.city: selectedCity.value.trim(),
        ApiParams.province: selectedProvince.value.trim(),
        // ApiParams.city: cityController.text.trim(),
        // ApiParams.province: stateNAController.text.trim(),
        ApiParams.postalCode: pinCodeController.text.trim(),
        ApiParams.latitude: selectedLatitude.value,
        ApiParams.longitude: selectedLongitude.value,
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isAddingAddress.value = false;
          Constant().showCommonSnackBar(message: AppTexts.addressUpdatedSuccessfully, isError: false);
          clearAddressForm();
          selectedAddressForEdit.value = null;
          getAddresses();
          Future.delayed(Duration(milliseconds: 500), () {
            Navigator.of(Get.context!).pop();
          });
        },
        onErrorCallback: (message, statusCode) {
          Constant().showCommonSnackBar(message: message, isError: true);
          isAddingAddress.value = false;
        },
        successMessage: '',
      ),
    );
  }

  void deleteAddress({required String addressId}) {
    isDeletingAddress.value = true;
    
    ApiClient().deleteRequest<Map<String, dynamic>>(
      url: ApiConstant.deleteAddress(addressId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isDeletingAddress.value = false;
          final responseMessage = data["message"] ?? AppTexts.addressDeletedSuccessfully;
          Constant().showCommonSnackBar(message: responseMessage);
          getAddresses();
        },
        onErrorCallback: (error, code) {
          isDeletingAddress.value = false;
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  void populateFormForEdit1(GetAddressModel address) {
    selectedAddressForEdit.value = address;
    fullNameController.text = address.label;
    addressController.text = address.address;

    selectedProvince.value = address.province;

    if (provinceToCities.containsKey(address.province)) {
      cities.value = provinceToCities[address.province] ?? ['Please choose one'];
    }

    selectedCity.value = address.city;

    phoneController.text = address.phone;
    pinCodeController.text = address.postalCode;
    selectedLatitude.value = address.latitude ?? 0.0;
    selectedLongitude.value = address.longitude ?? 0.0;
  }

  void populateFormForEdit(GetAddressModel address) {
    selectedAddressForEdit.value = address;
    fullNameController.text = address.label;
    addressController.text = address.address;
    selectedProvince.value = address.province;

    if (provinceToCities.containsKey(address.province)) {
      cities.value = provinceToCities[address.province] ?? ['Please choose one'];
    }

    selectedCity.value = address.city;

    // cityController.text = address.city;
    // stateNAController.text = address.province;
    phoneController.text = address.phone;
    pinCodeController.text = address.postalCode;
    // selectedCountry.value = address.country;
    selectedLatitude.value = address.latitude ?? 0.0;
    selectedLongitude.value = address.longitude ?? 0.0;
  }

  void clearAddressForm() {
    fullNameController.clear();
    selectedCity.value = "";
    selectedProvince.value = "";
    // cityController.clear();
    // stateNAController.clear();
    phoneController.clear();
    addressController.clear();
    pinCodeController.clear();
    selectedAddressForEdit.value = null;
    selectedLatitude.value = 0.0;
    selectedLongitude.value = 0.0;
  }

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

  void updateCitiesForProvince(String province) {
    if (province == 'Please choose one' || province.isEmpty) {
      cities.value = ['Please choose one'];
    } else {
      cities.value = provinceToCities[province] ?? ['Please choose one'];
    }

    selectedCity.value = 'Please choose one';
  }

  /// Add New Address Section
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  // final TextEditingController cityController = TextEditingController();
  // final TextEditingController stateNAController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();

  // RxString selectedCountry = AppTexts.india.obs;
  RxBool isAddingAddress = false.obs;
  RxBool isDeletingAddress = false.obs;
  Rx<GetAddressModel?> selectedAddressForEdit = Rx<GetAddressModel?>(null);
  
  RxBool isGeocodingAddress = false.obs;
  RxString geocodingError = ''.obs;
  String _lastAddressValue = '';
  DateTime? _lastGeocodeTime;

  Future<void> getAddressCoordinates(String address) async {
    if (address.trim().isEmpty) {
      selectedLatitude.value = 0.0;
      selectedLongitude.value = 0.0;
      geocodingError.value = '';
      return;
    }

    isGeocodingAddress.value = true;
    geocodingError.value = '';

    try {
      String fullAddress = address.trim();
      if (selectedCity.value.isNotEmpty && selectedCity.value != 'Please choose one') {
        fullAddress += ', $selectedCity';
      }
      if (selectedProvince.value.isNotEmpty && selectedProvince.value != 'Please choose one') {
        fullAddress += ', $selectedProvince';
      }
      fullAddress += ', India';

      List<Location> locations = await locationFromAddress(fullAddress);
      
      if (locations.isNotEmpty) {
        Location location = locations.first;
        selectedLatitude.value = location.latitude;
        selectedLongitude.value = location.longitude;
        geocodingError.value = '';
      } else {
        selectedLatitude.value = 0.0;
        selectedLongitude.value = 0.0;
        geocodingError.value = 'Address not found';
      }
    } catch (e) {
      selectedLatitude.value = 0.0;
      selectedLongitude.value = 0.0;
      geocodingError.value = 'Failed to get location: $e';
    } finally {
      isGeocodingAddress.value = false;
    }
  }

  void _triggerGeocodingIfNeeded() {
    final currentAddress = addressController.text.trim();
    
    if (currentAddress.length < 3) return;
    if (currentAddress == _lastAddressValue) return;
    final now = DateTime.now();
    if (_lastGeocodeTime != null && now.difference(_lastGeocodeTime!).inMilliseconds < 1000) {
      return;
    }
    
    _lastAddressValue = currentAddress;
    _lastGeocodeTime = now;
    
    Future.delayed(Duration(milliseconds: 800), () {
      if (addressController.text.trim() == currentAddress && !isGeocodingAddress.value) {
        getAddressCoordinates(currentAddress);
      }
    });
  }
  
  /// Location fields are already declared above

  /// Pin Point Section
  final TextEditingController searchLocationController = TextEditingController();
  final FocusNode searchLocationFocusNode = FocusNode();

  /// Push Notification Section
  var orderStatus = true.obs;
  var offers = true.obs;
  var newUpdates = false.obs;
  var subscriptions = false.obs;
  var loginAlerts = true.obs;
  var promos = false.obs;
  var recommendations = true.obs;
  
  /// Mark all notifications as read
  var isMarkingAllRead = false.obs;
  
  void markAllNotificationsAsRead() {
    isMarkingAllRead.value = true;
    
    ApiClient().patchRequest(
      url: "${ApiConstant.notificationsUrl}/${ApiParams.readAll}",
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isMarkingAllRead.value = false;
          final responseMessage = data["message"] ?? "All notifications marked as read";
          Constant().showCommonSnackBar(message: responseMessage);
        },
        onErrorCallback: (message, statusCode) {
          isMarkingAllRead.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

   /// Notification Section
  final List<Map<String, String>> transactionsList = [
    {
      'title': 'Order Completed',
      'subtitle': 'Thank you, stay safe at home, take care...',
      'time': '3h ago',
    },
    {
      'title': 'Order Completed',
      'subtitle': 'Thank you, stay safe at home, take care...',
      'time': 'Jul 23, 2022',
    },
    {
      'title': 'Order Completed',
      'subtitle': 'Thank you, stay safe at home, take care...',
      'time': 'Jul 10, 2022',
    },
    // New entries added below
    {
      'title': 'Payment Received',
      'subtitle': 'We have received your payment successfully.',
      'time': '1d ago',
    },
    {
      'title': 'Refund Processed',
      'subtitle': 'Your refund has been initiated.',
      'time': 'Jun 2, 2025',
    },
    {
      'title': 'Order Shipped',
      'subtitle': 'Your order has been shipped via Express Delivery.',
      'time': 'May 30, 2025',
    },
    {
      'title': 'Order Delivered',
      'subtitle': 'Your package was delivered successfully.',
      'time': 'May 28, 2025',
    },
    {
      'title': 'Order Canceled',
      'subtitle': 'Your recent order was canceled by the seller.',
      'time': 'May 25, 2025',
    },
  ];


  /// Language Section
  /// Language Section hide
  // TextEditingController searchLanguageController = TextEditingController();
  // FocusNode searchLanguageFocusNode = FocusNode();
  // RxString selectedLanguage = 'English (US)'.obs;
  // RxBool showClearLanguageButton = false.obs;
  // RxList<Map<String, dynamic>> filteredLanguages = <Map<String, dynamic>>[].obs;
  // final List<Map<String, dynamic>> allLanguages = [
  //   {'name': 'English (US)', 'flag': '🇺🇸', 'code': 'en_US'},
  //   {'name': 'English (UK)', 'flag': '🇬🇧', 'code': 'en_UK'},
  //   {'name': 'Indonesian', 'flag': '🇮🇩', 'code': 'id'},
  //   {'name': 'Russia', 'flag': '🇷🇺', 'code': 'ru'},
  //   {'name': 'French', 'flag': '🇫🇷', 'code': 'fr'},
  //   {'name': 'Chinese', 'flag': '🇨🇳', 'code': 'zh'},
  //   {'name': 'Hindi', 'flag': '🇮🇳', 'code': 'hi'},
  //   {'name': 'Arabic', 'flag': '🇸🇦', 'code': 'ar'},
  //   {'name': 'Spanish', 'flag': '🇪🇸', 'code': 'es'},
  //   {'name': 'Portuguese (Brazil)', 'flag': '🇧🇷', 'code': 'pt_BR'},
  //   {'name': 'German', 'flag': '🇩🇪', 'code': 'de'},
  //   {'name': 'Japanese', 'flag': '🇯🇵', 'code': 'ja'},
  //   {'name': 'Korean', 'flag': '🇰🇷', 'code': 'ko'},
  //   {'name': 'Turkish', 'flag': '🇹🇷', 'code': 'tr'},
  //   {'name': 'Italian', 'flag': '🇮🇹', 'code': 'it'},
  // ];

  @override
  void onInit() {
    super.onInit();
    /// Language Section hide
    // filteredLanguages.assignAll(allLanguages);

    searchController.addListener(() {
      showClearButton.value = searchController.text.isNotEmpty;
      filterAddresses(searchController.text);
    });
    
    addressController.addListener(() {
      _triggerGeocodingIfNeeded();
    });
    
    ever(selectedCity, (_) => _triggerGeocodingIfNeeded());
    ever(selectedProvince, (_) => _triggerGeocodingIfNeeded());
    
    getAddresses();
  }

  /// Language Section hide
  // void filterLanguages(String query) {
  //   if (query.isEmpty) {
  //     filteredLanguages.assignAll(allLanguages);
  //   } else {
  //     filteredLanguages.assignAll(
  //       allLanguages.where((lang) =>
  //           lang['name'].toLowerCase().contains(query.toLowerCase())),
  //     );
  //   }
  // }

  // void clearLanguageSearch() {
  //   searchController.clear();
  //   filterLanguages('');
  //   showClearButton.value = false;
  //   FocusScope.of(Get.context!).unfocus();
  // }

  // void selectLanguage(String language) {
  //   print("Selected Language: $language");
  //   selectedLanguage.value = language;
  //   update();
  // }

  @override
  void onClose() {
    searchController.dispose();
    fullNameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    pinCodeController.dispose();
    searchLocationController.dispose();
    searchFocusNode.dispose();
    super.onClose();
  }

}
