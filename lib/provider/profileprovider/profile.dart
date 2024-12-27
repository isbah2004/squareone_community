import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:squareone_community/constants/app_exports.dart';

class ProfileProvider extends ChangeNotifier {
  final Uri _url =
      Uri.parse('https://api.cloudinary.com/v1_1/dxhhsvyh9/upload');
  final storage = GetStorage();
  String _dateOfBirth = DataStore.userProfile!.dateOfBirth;
  String get dateOfBirth => _dateOfBirth;
  set dateOfBirth(String value) {
    _dateOfBirth = value;
    notifyListeners();
  }

  String _location = DataStore.userProfile!.location;
  String get location => _location;
  set location(String value) {
    _location = value;
    notifyListeners();
  }

  String _gender = DataStore.userProfile!.gender;
  String get gender => _gender;
  set gender(String value) {
    _gender = value;
    notifyListeners();
  }

  bool _loading = false;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _imageUrl;
  File? _image;
  String? get imageUrl => _imageUrl;
  File? get image => _image;
  set imageUrl(String? value) {
    _imageUrl = value;
    notifyListeners();
  }

  set image(File? value) {
    _image = value;
    notifyListeners();
  }

  Future<void> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    try {
      final XFile? pickedImage = await picker.pickImage(source: source);
      if (pickedImage != null) {
        image = File(pickedImage.path);
        uploadImage();
      }
    } catch (e) {
      log('Error picking image: $e');
    }
  }

  Future<void> uploadImage() async {
    loading = true;
    try {
      final request = http.MultipartRequest(
        'POST',
        _url,
      )
        ..fields['upload_preset'] = 'lsdkjo3u4'
        ..files.add(
          await http.MultipartFile.fromPath(
            'file',
            _image!.path,
          ),
        );
        final response = await request.send();
        if (response.statusCode == 200) {
         
          final responseData = await response.stream.toBytes();
        final  responseString = String.fromCharCodes(responseData);
         final data = jsonDecode(responseString);
         _imageUrl = data['url'];
         log(_imageUrl!);

        }
        
        loading = false;
    } catch (e) {
      loading = false;
    }
    finally{
      loading = false;
    }
    try {
      await Api.put(
          url: Url.editProfile,
          body: {'dateOfBirth': dateOfBirth, 'location': location});
    } catch (e) {
      loading = false;
    }
          // body: {'dateOfBirth': dateOfBirth, 'location': location});
    } 
    // catch (e) {
    //   loading = false;
    // }
  }

  // void login({
  //   required context,
  //   required String whatsAppNo,
  //   required String password,
  // }) async {
  //   loading = true;
  //   try {

  //     final Response response = await Api.post(url: Url.login, body: {
  //       'whatsAppNo': _phoneCode+whatsAppNo,
  //       'password': password,
  //     });
  //     final String message = jsonDecode(response.body)['message'];

  //     if (response.statusCode == 200) {
  //       Utils.showSuccessFlushbar(context: context, message: message);
  //       final Map<String,dynamic> data = jsonDecode(response.body)['data'];
  //        UserData userData = UserData.fromJson(data);
  //       storage.write('userData', userData.toJson());
  //     } else {
  //       Utils.showFailureFlushbar(context: context, message: message);
  //     }
  //   } catch (e) {
  //     Utils.showFailureFlushbar(
  //         context: context, message: 'An unknown error occurred');

  //   } finally {
  //     loading = false;
  //   }
  // }

