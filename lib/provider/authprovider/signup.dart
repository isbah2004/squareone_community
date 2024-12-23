import 'dart:developer';

import 'package:squareone_community/constants/app_exports.dart';

class SignUpProvider with ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;
 set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String _dateOfBirth = '';
  String get dateOfBirth => _dateOfBirth;
  set dateOfBirth(String value) {
    _dateOfBirth = value;
    notifyListeners();
  }

  String _gender = 'Male';
  String get gender => _gender;
  set gender(String value) {
    _gender = value;
    notifyListeners();
  }

  String _location = 'Airport';
  String get location => _location;
  set location(String value) {
    _location = value;
    notifyListeners();
  }

 List<String> genders= ['Male', 'Female'];

    List<String> areas = [
      
    "Abdullah Harron Road",
    "Abul Hassan Isphani Road",
    "Airport",
    "Bahadurabad",
    "Bahria Town Karachi",
    "Baldia Town",
    "Buffer Zone 2",
    "Cantt",
    "Clifton",
    "DHA Defence",
    "Federal B Area",
    "Gadap Town",
    "Garden West",
    "Gulberg Town",
    "Gulistan e Johar",
    "Gulshan e iqbal",
    "Jamshed Road",
    "Jamshed Town",
    "Kemari Town",
    "Korangi",
    "Landhi",
    "Landhi 1",
    "Liaqatabad",
    "Lyari Town",
    "M.A Jinnah Road",
    "Malir",
    "Mehmoodabad",
    "Nazimabad",
    "New Karachi",
    "North Karachi",
    "North Karachi Buffer Zone",
    "North Nazimabad",
    "Orangi Town",
    "Saddar Town",
    "Scheme 33",
    "Shah Faisal Town",
    "Shahrah e Faisal",
    "Sindh Industrial Trading Estate",
    "Tariq Road",
    "University Road"
  ];

  void register({
    required String fullName,
    required String email,
    required String whatsAppNo,
    required String password,

    
  }) async {
    loading =true;
    try {
      final Response response =
          await Api.post(url: Url.signUp, body: {
      'fullName': fullName,
      'whatsAppNo': whatsAppNo,
      'password': password,
      'dateOfBirth': dateOfBirth.toString(),
      'location': location,
      'gender': gender,
      'profileImage': '',
      'email': email,
    });
      if (response.statusCode == 200) {
        log(response.body);
      } else {
       
        log(response.body);
        log('Failed to load profile');
      }
    } catch (e) {
      log(e.toString());
    } finally {
      loading =false;
    }
  }





}
